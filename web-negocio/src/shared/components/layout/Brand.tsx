import { Link } from "react-router-dom";

export function Brand({
  compact = false,
  inverted = false,
}: {
  compact?: boolean;
  inverted?: boolean;
}) {
  // `inverted` se usa sobre fondos oscuros o de color, así que necesita la
  // versión del logo con letras claras.
  const logoSrc = inverted
    ? "/brand/logo-completo-oscuro.svg"
    : "/brand/logo-completo-claro.svg";
  const markSrc = inverted
    ? "/brand/icono-oscuro.svg"
    : "/brand/icono-claro.svg";

  return (
    <Link
      to="/dashboard"
      className="group inline-flex items-center gap-3"
      aria-label="ReservAll, ir al panel"
    >
      {compact ? (
        <img
          src={markSrc}
          alt=""
          aria-hidden="true"
          className="h-10 w-auto shrink-0 transition-transform group-hover:-rotate-3"
        />
      ) : (
        <span className="flex flex-col leading-none">
          <img
            src={logoSrc}
            alt="ReservAll"
            className="h-8 w-auto transition-transform group-hover:scale-[1.02] sm:h-9"
          />
          <span
            className={`mt-1.5 text-[10px] font-semibold uppercase tracking-[0.18em] ${
              inverted ? "text-white/70" : "text-secondary-text"
            }`}
          >
            Panel de negocio
          </span>
        </span>
      )}
    </Link>
  );
}
