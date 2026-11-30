import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '/services/api_service.dart';

class BookingDetailScreen extends StatefulWidget {
  final Map<String, dynamic>? initialBooking;

  const BookingDetailScreen({super.key, this.initialBooking});

  @override
  State<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends State<BookingDetailScreen> {
  Map<String, dynamic> booking = {};
  bool _initialized = false;
  bool _isRefreshing = false;

  final Color primaryColor = const Color(0xFFE2725B);
  final Color secondaryColor = const Color(0xFF2A9D8F);
  final Color backgroundColor = const Color(0xFFFAF6F1);
  final Color surfaceColor = const Color(0xFFFFFFFF);
  final Color textMainColor = const Color(0xFF2B2118);
  final Color textSecondaryColor = const Color(0xFF7A7267);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      final args = ModalRoute.of(context)?.settings.arguments;
      if (widget.initialBooking != null) {
        booking = Map<String, dynamic>.from(widget.initialBooking!);
      } else if (args is Map) {
        booking = Map<String, dynamic>.from(args);
      }

      final id = _reservationId;
      if (id != null && id.toString().isNotEmpty) {
        _refreshFromApi(id.toString());
      }
    }
  }

  dynamic get _reservationId =>
      booking['id_reserva'] ?? booking['id'] ?? booking['reservation_id'];

  Future<void> _refreshFromApi(String reservationId) async {
    setState(() => _isRefreshing = true);
    try {
      final prefs = await SharedPreferences.getInstance();
      final sessionCookie = prefs.getString('session_cookie');

      final headers = <String, String>{
        "accept": "application/json",
        "x-api-key": apiKey,
      };
      if (sessionCookie != null && sessionCookie.isNotEmpty) {
        headers["Cookie"] = sessionCookie;
      }

      final response = await http.get(
        Uri.parse("$baseUrl/client/reservations/$reservationId"),
        headers: headers,
      );

      if (!mounted) return;
      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body);
        if (decoded is Map<String, dynamic>) {
          final remoteData = decoded['data'] is Map<String, dynamic>
              ? Map<String, dynamic>.from(decoded['data'])
              : decoded['reserva'] is Map<String, dynamic>
              ? Map<String, dynamic>.from(decoded['reserva'])
              : Map<String, dynamic>.from(decoded);

          setState(() {
            booking = {...booking, ...remoteData};
          });
        }
      }
    } catch (_) {
    } finally {
      if (mounted) {
        setState(() => _isRefreshing = false);
      }
    }
  }

  String _formatTime(dynamic raw) {
    if (raw == null) return '—';
    final str = raw.toString().trim();
    if (str.isEmpty) return '—';
    if (str.length >= 5 && str.contains(':')) {
      return str.substring(0, 5);
    }
    return str;
  }

  String _cleanText(dynamic raw, {String fallback = '—'}) {
    if (raw == null) return fallback;
    final str = raw.toString().trim();
    if (str.isEmpty || str.toUpperCase() == 'NULO' || str.toLowerCase() == 'null') {
      return fallback;
    }
    return str;
  }

  @override
  Widget build(BuildContext context) {
    final idReserva = _cleanText(_reservationId);
    final businessName = _cleanText(
      booking['negocio_nombre'] ??
          booking['nombre_negocio'] ??
          booking['business'] ??
          (booking['negocio'] is Map ? booking['negocio']['nombre'] : null),
      fallback: 'No especificado',
    );
    final serviceName = _cleanText(
      booking['servicio_nombre'] ??
          booking['nombre_servicio'] ??
          booking['service'] ??
          (booking['servicio'] is Map ? booking['servicio']['nombre'] : null),
      fallback: booking['servicio_id'] != null
          ? 'Servicio #${booking['servicio_id']}'
          : 'No especificado',
    );
    final dateStr = _cleanText(booking['fecha'] ?? booking['date']);
    final startTime = _formatTime(booking['hora_inicio'] ?? booking['time']);
    final endTime = _formatTime(booking['hora_fin']);
    final timeRange = endTime != '—' ? '$startTime - $endTime' : startTime;
    final status = _cleanText(
      booking['estado'] ?? booking['status'],
      fallback: 'pendiente',
    );
    final comment = _cleanText(booking['comentario'], fallback: '');
    final reason = _cleanText(booking['motivo'], fallback: '');

    final isCancelled = status.toLowerCase().contains('cancel');

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          idReserva != '—' ? 'Reserva #$idReserva' : 'Detalle de reserva',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: secondaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: booking.isEmpty
          ? Center(
              child: Text(
                'No se recibieron los datos de la reserva.',
                style: TextStyle(fontSize: 16, color: textSecondaryColor),
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (_isRefreshing)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: LinearProgressIndicator(color: secondaryColor),
                    ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: surfaceColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (idReserva != '—') ...[
                          Text(
                            'ID Reserva: #$idReserva',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: textSecondaryColor,
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                        Text(
                          'Negocio: $businessName',
                          style: TextStyle(fontSize: 17, color: textMainColor),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Servicio: $serviceName',
                          style: TextStyle(fontSize: 17, color: textMainColor),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Fecha: $dateStr',
                          style: TextStyle(fontSize: 17, color: textMainColor),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Horario: $timeRange',
                          style: TextStyle(fontSize: 17, color: textMainColor),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Estado: $status',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: isCancelled ? primaryColor : secondaryColor,
                          ),
                        ),
                        if (comment.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            'Comentario: $comment',
                            style: TextStyle(
                              fontSize: 16,
                              color: textMainColor,
                            ),
                          ),
                        ],
                        if (reason.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Text(
                            'Motivo: $reason',
                            style: TextStyle(
                              fontSize: 16,
                              color: textMainColor,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  if (!isCancelled)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pop(context, {'cancel_requested': true, 'id_reserva': booking['id_reserva']});
                        },
                        child: const Text(
                          'Cancelar reserva',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}