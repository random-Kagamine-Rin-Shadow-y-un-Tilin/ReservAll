import { useEffect, useState } from "react";
import { Link, useNavigate } from "react-router-dom";
import {
  LuBell,
  LuBellOff,
  LuBellRing,
  LuCheck,
  LuDownload,
  LuLogOut,
  LuMail,
  LuPencil,
  LuSmartphone,
  LuStore,
  LuUser,
} from "react-icons/lu";
import { useAuth } from "../../auth/hooks/useAuth";
import { useShop } from "../../shop/hooks/useShop";
import { ProfileEditModal } from "../../auth/components/ProfileEditModal";
import {
  disablePushNotifications,
  enablePushNotifications,
  getPushStatus,
  pushErrorInfo,
  pushTroubleshootingHint,
  sendTestPush,
  showLocalNotification,
  type PushStatus,
} from "../../../lib/push";
import { useInstallPrompt } from "../../../shared/hooks/useInstallPrompt";
import { Badge } from "../../../shared/components/ui/Badge";
import { Button } from "../../../shared/components/ui/Button";
import { Card, CardHeader } from "../../../shared/components/ui/Card";
import { PageHeader } from "../../../shared/components/ui/PageHeader";

export function AccountPage() {
  const { user, logout } = useAuth();
  const { shops, selectedShop, loading: shopLoading } = useShop();
  const navigate = useNavigate();
  const [editOpen, setEditOpen] = useState(false);
  const [saved, setSaved] = useState(false);

  const [pushStatus, setPushStatus] = useState<PushStatus>("available");
  const [pushBusy, setPushBusy] = useState(false);
  const [pushMessage, setPushMessage] = useState<string | null>(null);
  const [pushHint, setPushHint] = useState<string | null>(null);
  const { canInstall, installed, install } = useInstallPrompt();

  useEffect(() => {
    void getPushStatus().then(setPushStatus);
  }, []);

  async function handleLogout() {
    await logout();
    navigate("/login", { replace: true });
  }

  async function handleEnablePush() {
    setPushBusy(true);
    setPushMessage(null);
    setPushHint(null);
    try {
      const status = await enablePushNotifications();
      setPushStatus(status);
      setPushMessage(
        status === "subscribed"
          ? "Notificaciones activadas. Te avisaremos cuando empiece una reserva."
          : status === "denied"
            ? "El navegador bloqueó las notificaciones. Actívalas desde los ajustes del sitio."
            : "No se pudo activar las notificaciones en este navegador.",
      );
    } catch (error) {
      const info = pushErrorInfo(error);
      setPushMessage(info.message);
      setPushHint(pushTroubleshootingHint(info.code));
    } finally {
      setPushBusy(false);
    }
  }

  async function handleDisablePush() {
    setPushBusy(true);
    setPushMessage(null);
    setPushHint(null);
    try {
      const status = await disablePushNotifications();
      setPushStatus(status);
      setPushMessage("Notificaciones desactivadas en este dispositivo.");
    } catch (error) {
      setPushMessage(
        error instanceof Error
          ? error.message
          : "No pudimos desactivar las notificaciones.",
      );
    } finally {
      setPushBusy(false);
    }
  }

  async function handleTestPush() {
    setPushBusy(true);
    setPushMessage(null);
    setPushHint(null);
    try {
      const sent = await sendTestPush();
      setPushMessage(
        sent > 0
          ? `Notificación enviada a ${sent} dispositivo${sent === 1 ? "" : "s"}.`
          : "El servidor no encontró una suscripción activa.",
      );
      setPushHint(
        sent > 0
          ? "Si no aparece, revisa Windows > Sistema > Notificaciones (Chrome activado y No molestar desactivado) y la bandeja de notificaciones del sistema."
          : "Desactiva y vuelve a activar las notificaciones para renovar la suscripción.",
      );
    } catch (error) {
      const info = pushErrorInfo(error);
      setPushMessage(info.message);
      setPushHint(pushTroubleshootingHint(info.code));
    } finally {
      setPushBusy(false);
    }
  }

  async function handleLocalTest() {
    setPushBusy(true);
    setPushMessage(null);
    setPushHint(null);
    try {
      await showLocalNotification("Prueba local de ReservAll", {
        body: "Si ves este aviso, el navegador puede mostrar notificaciones.",
        tag: "reservall-prueba-local",
        icon: "/icons/icon-192.png",
        badge: "/icons/icon-192.png",
        data: { url: "/perfil" },
      });
      setPushMessage(
        "Aviso local solicitado. Si no aparece, el sistema o el navegador lo están bloqueando.",
      );
      setPushHint(
        "Revisa Windows > Sistema > Notificaciones y Chrome > Configuración > Privacidad y seguridad > Configuración de sitios > Notificaciones.",
      );
    } catch (error) {
      const info = pushErrorInfo(error);
      setPushMessage(info.message);
    } finally {
      setPushBusy(false);
    }
  }

  return (
    <div className="space-y-6">
      <PageHeader
        eyebrow="Cuenta"
        title="Mi cuenta"
        description="Los datos de la persona que administra el negocio en ReservAll."
      />

      <div className="grid gap-6 lg:grid-cols-[1.3fr_1fr]">
        <Card>
          <CardHeader
            title="Datos de la cuenta"
            subtitle="Información asociada a tu sesión"
            icon={<LuUser />}
          />
          <div className="space-y-4 p-5">
            <div className="flex items-center gap-4">
              <span className="flex size-16 items-center justify-center rounded-2xl bg-secondary-tint font-display text-2xl font-extrabold text-secondary">
                {user?.nombre?.charAt(0).toUpperCase() ?? "R"}
              </span>
              <div>
                <p className="font-display text-lg font-bold text-foreground">
                  {user?.nombre ?? "Propietario"}
                </p>
                <Badge tone="primary" className="mt-1">
                  Cuenta de negocio
                </Badge>
              </div>
            </div>

            <div className="grid gap-3 sm:grid-cols-2">
              <div className="rounded-xl border border-border/70 bg-surface/60 p-4">
                <p className="flex items-center gap-1.5 text-[10px] font-bold uppercase tracking-wide text-secondary-text">
                  <LuMail size={11} />
                  Correo electrónico
                </p>
                <p className="mt-1 truncate text-sm font-semibold text-foreground">
                  {user?.correo ?? "—"}
                </p>
              </div>

              <div className="rounded-xl border border-border/70 bg-surface/60 p-4">
                <p className="flex items-center gap-1.5 text-[10px] font-bold uppercase tracking-wide text-secondary-text">
                  <LuStore size={11} />
                  Negocios
                </p>
                <p className="mt-1 text-sm font-semibold text-foreground">
                  {shopLoading
                    ? "Cargando..."
                    : `${shops.length} ${shops.length === 1 ? "negocio" : "negocios"}`}
                </p>
              </div>
            </div>

            {saved && (
              <div className="rounded-xl border border-success/20 bg-success-tint px-4 py-3 text-xs font-medium text-success">
                Tus datos se actualizaron correctamente.
              </div>
            )}

            <div className="flex flex-col gap-2 border-t border-border/70 pt-4 sm:flex-row sm:justify-end">
              <Button
                variant="outline"
                leftIcon={<LuPencil size={15} />}
                onClick={() => {
                  setSaved(false);
                  setEditOpen(true);
                }}
              >
                Editar mis datos
              </Button>
              <Button
                variant="outline"
                leftIcon={<LuLogOut size={15} />}
                onClick={handleLogout}
              >
                Cerrar sesión
              </Button>
            </div>
          </div>
        </Card>

        <Card>
          <CardHeader
            title="Negocio activo"
            subtitle="El local que estás administrando"
            icon={<LuStore />}
          />
          <div className="p-5">
            {shopLoading ? (
              <div className="space-y-3">
                <div className="h-28 w-full animate-pulse rounded-xl bg-surface-muted" />
                <div className="h-4 w-2/3 animate-pulse rounded-full bg-surface-muted" />
                <div className="h-3 w-full animate-pulse rounded-full bg-surface-muted" />
              </div>
            ) : selectedShop ? (
              <div className="rounded-2xl border border-border/70 bg-surface/60 p-4">
                {selectedShop.imagen_negocio &&
                selectedShop.imagen_negocio !== "null" ? (
                  <img
                    src={selectedShop.imagen_negocio}
                    alt={selectedShop.nombre}
                    className="h-28 w-full rounded-xl bg-surface-muted object-contain"
                  />
                ) : (
                  <div className="flex h-28 items-center justify-center rounded-xl bg-surface-muted text-3xl text-primary">
                    <LuStore />
                  </div>
                )}
                <p className="mt-3 font-display text-base font-bold text-foreground">
                  {selectedShop.nombre}
                </p>
                <p className="mt-1 line-clamp-2 text-xs leading-relaxed text-secondary-text">
                  {selectedShop.descripcion || "Sin descripción."}
                </p>
                <Link
                  to="/negocio"
                  className="mt-4 inline-flex text-xs font-semibold text-primary hover:underline"
                >
                  Ver perfil del negocio
                </Link>
              </div>
            ) : (
              <div className="rounded-xl border border-dashed border-border-strong bg-surface/60 px-4 py-8 text-center">
                <p className="text-sm font-semibold text-foreground">
                  Sin negocio seleccionado
                </p>
                <Link
                  to="/negocio/registrar"
                  className="mt-2 inline-flex text-xs font-semibold text-primary hover:underline"
                >
                  Registrar un negocio
                </Link>
              </div>
            )}
          </div>
        </Card>
      </div>

      <Card>
        <CardHeader
          title="Notificaciones y app"
          subtitle="Instala ReservAll y recibe avisos cuando empiece una reserva"
          icon={<LuBell />}
        />
        <div className="grid gap-4 p-5 lg:grid-cols-2">
          <div className="rounded-2xl border border-border/70 bg-surface/60 p-4">
            <div className="flex items-start gap-3">
              <span className="flex size-10 shrink-0 items-center justify-center rounded-xl bg-primary-tint text-primary">
                <LuSmartphone size={18} />
              </span>
              <div className="min-w-0 flex-1">
                <div className="flex flex-wrap items-center gap-2">
                  <p className="text-sm font-bold text-foreground">
                    App en tu dispositivo
                  </p>
                  {installed && (
                    <Badge tone="success" dot>
                      Instalada
                    </Badge>
                  )}
                </div>
                <p className="mt-1 text-xs leading-relaxed text-secondary-text">
                  La agenda y las reservas quedan guardadas para consultarlas
                  sin internet.
                </p>

                <div className="mt-3">
                  {installed ? (
                    <p className="flex items-center gap-1.5 text-xs font-semibold text-success">
                      <LuCheck size={14} />
                      Ya puedes abrir ReservAll como una app.
                    </p>
                  ) : canInstall ? (
                    <Button
                      size="sm"
                      leftIcon={<LuDownload size={15} />}
                      onClick={() => void install()}
                    >
                      Instalar app
                    </Button>
                  ) : (
                    <p className="text-[11px] leading-relaxed text-secondary-text">
                      En Chrome o Edge usa el menú del navegador y elige
                      «Instalar aplicación». En iPhone: Compartir → Añadir a
                      pantalla de inicio.
                    </p>
                  )}
                </div>
              </div>
            </div>
          </div>

          <div className="rounded-2xl border border-border/70 bg-surface/60 p-4">
            <div className="flex items-start gap-3">
              <span className="flex size-10 shrink-0 items-center justify-center rounded-xl bg-secondary-tint text-secondary">
                {pushStatus === "subscribed" ? (
                  <LuBellRing size={18} />
                ) : (
                  <LuBellOff size={18} />
                )}
              </span>
              <div className="min-w-0 flex-1">
                <div className="flex flex-wrap items-center gap-2">
                  <p className="text-sm font-bold text-foreground">
                    Avisos de reservas
                  </p>
                  <Badge
                    tone={pushStatus === "subscribed" ? "success" : "neutral"}
                    dot
                  >
                    {pushStatus === "subscribed"
                      ? "Activadas"
                      : pushStatus === "denied"
                        ? "Bloqueadas"
                        : pushStatus === "unsupported"
                          ? "No disponibles"
                          : "Desactivadas"}
                  </Badge>
                </div>
                <p className="mt-1 text-xs leading-relaxed text-secondary-text">
                  Recibe una notificación push cuando llegue la hora de una
                  reserva, incluso con la app cerrada.
                </p>

                <div className="mt-3 flex flex-wrap gap-2">
                  {pushStatus === "subscribed" ? (
                    <>
                      <Button
                        size="sm"
                        variant="outline"
                        leftIcon={<LuBellRing size={15} />}
                        loading={pushBusy}
                        onClick={handleTestPush}
                      >
                        Probar aviso
                      </Button>
                      <Button
                        size="sm"
                        variant="ghost"
                        loading={pushBusy}
                        onClick={handleLocalTest}
                      >
                        Probar en este dispositivo
                      </Button>
                      <Button
                        size="sm"
                        variant="ghost"
                        loading={pushBusy}
                        onClick={handleDisablePush}
                      >
                        Desactivar
                      </Button>
                    </>
                  ) : (
                    <Button
                      size="sm"
                      leftIcon={<LuBell size={15} />}
                      loading={pushBusy}
                      disabled={
                        pushStatus === "unsupported" || pushStatus === "denied"
                      }
                      onClick={handleEnablePush}
                    >
                      Activar notificaciones
                    </Button>
                  )}
                </div>

                {pushStatus === "unsupported" && (
                  <p className="mt-2 text-[11px] leading-relaxed text-secondary-text">
                    Este navegador no soporta notificaciones push. En iPhone,
                    instala primero la app desde Compartir.
                  </p>
                )}

                {pushStatus === "denied" && (
                  <p className="mt-2 text-[11px] leading-relaxed text-secondary-text">
                    Permite las notificaciones desde los ajustes del sitio en
                    tu navegador y vuelve a intentarlo.
                  </p>
                )}

                {pushMessage && (
                  <p className="mt-2 rounded-lg bg-card px-3 py-2 text-[11px] font-medium text-secondary-text">
                    {pushMessage}
                  </p>
                )}

                {pushHint && (
                  <p className="mt-2 rounded-lg border border-border/70 bg-surface/60 px-3 py-2 text-[11px] leading-relaxed text-secondary-text">
                    {pushHint}
                  </p>
                )}
              </div>
            </div>
          </div>
        </div>
      </Card>

      {user && (
        <ProfileEditModal
          isOpen={editOpen}
          onClose={() => setEditOpen(false)}
          onSaved={() => setSaved(true)}
          user={user}
        />
      )}
    </div>
  );
}
