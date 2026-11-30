import 'package:flutter/material.dart';

/// Logotipo oficial de ReservAll.
///
/// Usa la variante de letras oscuras sobre fondos claros y, con [onDark],
/// la de letras claras para fondos oscuros o de color.
class ReservAllLogo extends StatelessWidget {
  const ReservAllLogo({super.key, this.height = 48, this.onDark = false});

  final double height;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      onDark
          ? 'assets/branding/logo-completo-oscuro.png'
          : 'assets/branding/logo-completo-claro.png',
      height: height,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'ReservAll',
    );
  }
}

/// Isotipo de ReservAll (solo la marca) para espacios reducidos.
class ReservAllMark extends StatelessWidget {
  const ReservAllMark({super.key, this.size = 40, this.onDark = false});

  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      onDark
          ? 'assets/branding/icono-oscuro.png'
          : 'assets/branding/icono-claro.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.high,
      semanticLabel: 'ReservAll',
    );
  }
}
