import { apiRequest, jsonRequest } from "./request";
import {
  getServiceWorkerRegistration,
  supportsServiceWorker,
  waitForServiceWorker,
} from "./pwa";

export type PushStatus =
  | "unsupported"
  | "denied"
  | "subscribed"
  | "available";

const SUBSCRIBED_FLAG = "reservall:push-subscribed:v1";

export type PushFailure =
  | "offline"
  | "permission"
  | "service-worker"
  | "invalid-key"
  | "push-service"
  | "server"
  | "unknown";

export class PushActivationError extends Error {
  readonly code: PushFailure;

  constructor(code: PushFailure, message: string) {
    super(message);
    this.name = "PushActivationError";
    this.code = code;
  }
}

function isPushActivationError(error: unknown): error is PushActivationError {
  return error instanceof PushActivationError;
}

function errorDetails(error: unknown): { name: string; message: string } {
  return {
    name: error instanceof Error ? error.name : "",
    message: error instanceof Error ? error.message : String(error ?? ""),
  };
}

/**
 * Traduce los DOMException del navegador a mensajes accionables en español.
 * "Registration failed - push service error" no viene del backend: significa
 * que el servicio push del navegador (FCM/autopush/APNs) no respondió.
 */
export function pushErrorInfo(error: unknown): {
  code: PushFailure;
  message: string;
} {
  if (isPushActivationError(error)) {
    return { code: error.code, message: error.message };
  }

  const { name, message } = errorDetails(error);
  const text = `${name} ${message}`;

  if (/notallowed|permission|denied/i.test(text)) {
    return {
      code: "permission",
      message:
        "El navegador bloqueó las notificaciones. Permítelas desde los ajustes del sitio y vuelve a intentarlo.",
    };
  }
  if (
    (typeof navigator !== "undefined" && navigator.onLine === false) ||
    /network|offline|fetch/i.test(text)
  ) {
    return {
      code: "offline",
      message: "Sin conexión. Conéctate a internet para activar las notificaciones.",
    };
  }
  if (/invalidaccess|invalidcharacter|applicationServerKey|vapid|key/i.test(text)) {
    return {
      code: "invalid-key",
      message:
        "La clave de notificaciones del servidor no es válida. Contacta con soporte.",
    };
  }
  if (/push service|registration failed|abort|timeout/i.test(text)) {
    return {
      code: "push-service",
      message:
        "El navegador no pudo completar el registro de notificaciones. Revisa la conexión y las ayudas de abajo.",
    };
  }
  if (/serviceworker|service worker/i.test(text)) {
    return {
      code: "service-worker",
      message:
        "El service worker no está disponible. Recarga la página e inténtalo de nuevo.",
    };
  }

  return {
    code: "unknown",
    message: "No pudimos activar las notificaciones. Inténtalo de nuevo en una ventana normal.",
  };
}

/** Consejos según el navegador cuando falla el registro push. */
export function pushTroubleshootingHint(code: PushFailure): string {
  if (code === "offline") {
    return "Comprueba tu conexión y vuelve a pulsar «Activar notificaciones».";
  }
  if (code === "invalid-key") {
    return "La configuración VAPID del servidor debe revisarse antes de volver a intentarlo.";
  }

  const userAgent = typeof navigator === "undefined" ? "" : navigator.userAgent;
  if (/iPhone|iPad|iPod/i.test(userAgent)) {
    return "En iPhone o iPad, abre ReservAll desde la app añadida a la pantalla de inicio: Safari en una pestaña normal no admite notificaciones push.";
  }
  if (typeof navigator !== "undefined" && "brave" in navigator) {
    return "Si usas Brave, activa «Usar servicios de Google para notificaciones push» en brave://settings/privacy y vuelve a intentarlo.";
  }
  return "No uses modo incógnito; desactiva VPN, proxy o extensiones bloqueadoras y permite notificaciones para este sitio. Si vuelve a fallar, prueba en Chrome o Edge.";
}

function supportsPush(): boolean {
  return (
    typeof window !== "undefined" &&
    supportsServiceWorker() &&
    "PushManager" in window &&
    "Notification" in window
  );
}

function markSubscribed(value: boolean): void {
  try {
    if (value) window.localStorage.setItem(SUBSCRIBED_FLAG, "1");
    else window.localStorage.removeItem(SUBSCRIBED_FLAG);
  } catch {
    // Sin acceso al almacenamiento.
  }
}

export function hasPushSubscriptionFlag(): boolean {
  try {
    return window.localStorage.getItem(SUBSCRIBED_FLAG) === "1";
  } catch {
    return false;
  }
}

function urlBase64ToUint8Array(base64String: string): Uint8Array<ArrayBuffer> {
  const padding = "=".repeat((4 - (base64String.length % 4)) % 4);
  const base64 = (base64String + padding)
    .replace(/-/g, "+")
    .replace(/_/g, "/");
  const rawData = window.atob(base64);
  const output = new Uint8Array(new ArrayBuffer(rawData.length));

  for (let index = 0; index < rawData.length; index += 1) {
    output[index] = rawData.charCodeAt(index);
  }

  return output;
}

function isValidVapidKey(publicKey: string): boolean {
  try {
    const bytes = urlBase64ToUint8Array(publicKey);
    return bytes.length === 65 && bytes[0] === 4;
  } catch {
    return false;
  }
}

function subscriptionUsesKey(subscription: PushSubscription, publicKey: string): boolean {
  const raw = subscription.options?.applicationServerKey;
  if (!raw) return false;

  const bytes =
    raw instanceof Uint8Array ? raw : new Uint8Array(raw as ArrayBuffer);
  const expected = urlBase64ToUint8Array(publicKey);
  return (
    bytes.length === expected.length &&
    bytes.every((value, index) => value === expected[index])
  );
}

async function getVapidPublicKey(): Promise<string> {
  const data = await apiRequest<{ publicKey: string }>(
    "/push/public-key",
    { cache: "no-store" },
    "No pudimos preparar las notificaciones push.",
  );

  if (!data?.publicKey) {
    throw new PushActivationError(
      "server",
      "El servidor no tiene configuradas las notificaciones push.",
    );
  }
  if (!isValidVapidKey(data.publicKey)) {
    throw new PushActivationError(
      "invalid-key",
      "La clave de notificaciones del servidor no es válida. Contacta con soporte.",
    );
  }

  return data.publicKey;
}

async function postSubscription(subscription: PushSubscription): Promise<void> {
  const json = subscription.toJSON();
  const keys = json.keys;

  if (!keys?.p256dh || !keys?.auth) {
    throw new Error("El navegador no devolvió las claves de la suscripción push.");
  }

  await jsonRequest(
    "/push/subscribe",
    "POST",
    {
      endpoint: subscription.endpoint,
      expirationTime: subscription.expirationTime,
      keys: { p256dh: keys.p256dh, auth: keys.auth },
      user_agent: navigator.userAgent,
    },
    "No pudimos guardar la suscripción a notificaciones.",
  );
}

export async function getPushStatus(): Promise<PushStatus> {
  if (!supportsPush()) return "unsupported";
  if (Notification.permission === "denied") return "denied";

  try {
    const registration = await getServiceWorkerRegistration();
    if (!registration) return "available";

    const subscription = await registration.pushManager.getSubscription();
    if (subscription && Notification.permission === "granted") {
      markSubscribed(true);
      return "subscribed";
    }
    markSubscribed(false);
  } catch {
    // Si el navegador falla al consultar la suscripción, se ofrece activarla.
  }

  return "available";
}

export async function enablePushNotifications(): Promise<PushStatus> {
  if (!supportsPush()) return "unsupported";

  if (typeof navigator !== "undefined" && navigator.onLine === false) {
    throw new PushActivationError(
      "offline",
      "Sin conexión. Conéctate a internet para activar las notificaciones.",
    );
  }

  const permission = await Notification.requestPermission();
  if (permission !== "granted") return permission === "denied" ? "denied" : "available";

  let registration: ServiceWorkerRegistration | null;
  try {
    registration = await waitForServiceWorker();
  } catch {
    registration = null;
  }
  if (!registration) {
    throw new PushActivationError(
      "service-worker",
      "El service worker no está disponible. Recarga la página e inténtalo de nuevo.",
    );
  }

  let publicKey: string;
  try {
    publicKey = await getVapidPublicKey();
  } catch (error) {
    if (isPushActivationError(error)) throw error;
    const { message } = errorDetails(error);
    throw new PushActivationError(
      "server",
      message || "No pudimos preparar las notificaciones push.",
    );
  }

  let existing: PushSubscription | null = null;
  try {
    existing = await registration.pushManager.getSubscription();
  } catch {
    // Si no se puede consultar, se intenta crear una suscripción nueva.
  }

  // Tras rotar la clave VAPID, la suscripción antigua ya no sirve para enviar.
  if (existing && !subscriptionUsesKey(existing, publicKey)) {
    await existing.unsubscribe().catch(() => undefined);
    existing = null;
  }

  let subscription: PushSubscription;
  try {
    subscription =
      existing ??
      (await registration.pushManager.subscribe({
        userVisibleOnly: true,
        applicationServerKey: urlBase64ToUint8Array(publicKey),
      }));
  } catch (error) {
    const info = pushErrorInfo(error);
    throw new PushActivationError(info.code, info.message);
  }

  try {
    await postSubscription(subscription);
  } catch (error) {
    markSubscribed(false);
    const { message } = errorDetails(error);
    throw new PushActivationError(
      "server",
      message || "No pudimos guardar la suscripción a notificaciones.",
    );
  }

  markSubscribed(true);
  return "subscribed";
}

export async function disablePushNotifications(): Promise<PushStatus> {
  if (!supportsPush()) return "unsupported";

  const registration = await getServiceWorkerRegistration();
  const subscription = await registration?.pushManager.getSubscription();

  if (subscription) {
    try {
      await jsonRequest(
        "/push/unsubscribe",
        "POST",
        { endpoint: subscription.endpoint },
        "No pudimos quitar la suscripción a notificaciones.",
      );
    } catch {
      // Aunque el backend no responda, se desactiva en este dispositivo.
    }

    await subscription.unsubscribe().catch(() => undefined);
  }

  markSubscribed(false);
  return getPushStatus();
}

/**
 * Quita la suscripción del backend sin borrarla del navegador. Se usa al
 * cerrar sesión para que otra cuenta en el mismo dispositivo no reciba avisos
 * de la cuenta anterior. Al volver a entrar se registra de nuevo.
 */
export async function detachPushSubscriptionFromServer(): Promise<void> {
  if (!supportsPush()) return;

  try {
    const registration = await getServiceWorkerRegistration();
    const subscription = await registration?.pushManager.getSubscription();
    if (!subscription) return;

    await jsonRequest(
      "/push/unsubscribe",
      "POST",
      { endpoint: subscription.endpoint },
      "No pudimos quitar la suscripción a notificaciones.",
    );
    markSubscribed(false);
  } catch {
    // Si no hay conexión, el backend limpiará la suscripción cuando pueda.
  }
}

/**
 * Vuelve a registrar la suscripción existente en el backend. Sirve cuando el
 * navegador conserva la suscripción pero la base de datos del servidor cambió.
 */
export async function syncPushSubscription(): Promise<void> {
  if (!supportsPush() || Notification.permission !== "granted") return;

  try {
    const registration = await getServiceWorkerRegistration();
    const subscription = await registration?.pushManager.getSubscription();
    if (!subscription) return;

    await postSubscription(subscription);
    markSubscribed(true);
  } catch {
    // Si el servidor no tiene la suscripción, se permite el aviso local de
    // respaldo mientras se reintenta en el próximo arranque.
    markSubscribed(false);
  }
}

export async function sendTestPush(): Promise<number> {
  const result = await jsonRequest<{ sent?: number }>(
    "/push/test",
    "POST",
    {},
    "No pudimos enviar la notificación de prueba.",
  );
  return result?.sent ?? 0;
}

export async function showLocalNotification(
  title: string,
  options: NotificationOptions = {},
): Promise<void> {
  if (typeof window === "undefined" || !("Notification" in window)) return;
  if (Notification.permission !== "granted") return;

  const payload: NotificationOptions = {
    icon: "/icons/icon-192.png",
    badge: "/icons/icon-192.png",
    ...options,
  };

  try {
    const registration = await getServiceWorkerRegistration();
    if (registration) {
      await registration.showNotification(title, payload);
      return;
    }
  } catch {
    // Se intenta con la API clásica.
  }

  try {
    new Notification(title, payload);
  } catch {
    // Algunos navegadores solo permiten notificaciones desde el service worker.
  }
}
