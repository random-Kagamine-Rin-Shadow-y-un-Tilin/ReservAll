import 'package:flutter/material.dart';
import 'dart:convert';
import '/models/shop.dart';
import '/services/api_service.dart';
import '/services/booking_facade.dart';
import '/services/service_description_helper.dart';

class BookingCreateScreen extends StatefulWidget {
  const BookingCreateScreen({super.key});

  @override
  State<BookingCreateScreen> createState() => _BookingCreateScreenState();
}

class _BookingCreateScreenState extends State<BookingCreateScreen> {
  bool isLoading = false;
  bool isLoadingTimes = false;
  Shop? shop;
  ShopDetail? detail;

  int? selectedServiceId;

  DateTime selectedDate = DateTime.now();
  String? selectedTime;
  List<String> availableTimes = [];
  String? noAvailabilityMessage;

  final TextEditingController commentController = TextEditingController();

  final Color primaryColor = const Color(0xFFE2725B);
  final Color secondaryColor = const Color(0xFF2A9D8F);
  final Color backgroundColor = const Color(0xFFFAF6F1);
  final Color surfaceColor = const Color(0xFFFFFFFF);
  final Color textMainColor = const Color(0xFF2B2118);
  final Color textSecondaryColor = const Color(0xFF7A7267);

  @override
  void dispose() {
    commentController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (shop == null) {
      final args = ModalRoute.of(context)?.settings.arguments;
      if (args is Shop) {
        shop = args;
        _loadShopDetail(shop!.id);
      } else if (args is Map) {
        shop = Shop.fromJson(Map<String, dynamic>.from(args));
        _loadShopDetail(shop!.id);
      }
    }
  }

  Future<void> _loadShopDetail(dynamic shopId) async {
    try {
      final result = await fetchShopDetail(shopId);
      if (!mounted) return;
      setState(() {
        detail = result;
      });
    } catch (e) {
      debugPrint("Error al cargar servicios del negocio: $e");
    }
  }

  String _normalizeSlot(String raw) => BookingFacade.normalizeSlot(raw);

  Future<Set<String>> _getLocalBookedSlots(dynamic shopId, String dateStr) =>
      BookingFacade.getLocalBookedSlots(shopId, dateStr);

  Future<void> _markSlotBookedLocally(
    dynamic shopId,
    String dateStr,
    String slot,
  ) =>
      BookingFacade.markSlotBookedLocally(shopId, dateStr, slot);

  int get _selectedDurationMinutes {
    if (selectedServiceId == null) return 30;
    final servicios = detail?.servicios ?? [];
    for (final raw in servicios) {
      if (raw is! Map) continue;
      final sId =
          int.tryParse((raw['id_servicio'] ?? raw['id'] ?? '0').toString()) ??
              0;
      if (sId == selectedServiceId) {
        final dur = int.tryParse(
              (raw['duracion_minutos'] ?? raw['duracion'] ?? '30').toString(),
            ) ??
            30;
        return dur > 0 ? dur : 30;
      }
    }
    return 30;
  }

  int? _timeToMinutes(String hhmm) {
    final clean = _normalizeSlot(hhmm);
    if (clean.isEmpty) return null;
    final parts = clean.split(':');
    if (parts.length < 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null) return null;
    return h * 60 + m;
  }

  String _dayNameSpanish(DateTime date) {
    const days = [
      'lunes',
      'martes',
      'miercoles',
      'jueves',
      'viernes',
      'sabado',
      'domingo',
    ];
    return days[date.weekday - 1];
  }

  String _normalizeDay(String text) {
    return text
        .trim()
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u');
  }

  bool _isSlotMarkedBookedInMap(Map slotMap) {
    if (slotMap['disponible'] == false) return true;
    if (slotMap['ocupado'] == true || slotMap['reservado'] == true) return true;
    final status = (slotMap['estado'] ?? slotMap['status'] ?? '')
        .toString()
        .trim()
        .toLowerCase();
    return status == 'ocupado' ||
        status == 'reservado' ||
        status == 'bloqueado' ||
        status == 'no_disponible';
  }

  String? _extractAvailableSlotString(dynamic slot) {
    if (slot == null) return null;
    if (slot is Map) {
      if (_isSlotMarkedBookedInMap(slot)) return null;
      final raw = (slot['hora_inicio'] ??
              slot['hora'] ??
              slot['inicio'] ??
              slot['horario'] ??
              slot['time'] ??
              '')
          .toString();
      final norm = _normalizeSlot(raw);
      return norm.isEmpty ? null : norm;
    }
    final norm = _normalizeSlot(slot.toString());
    return norm.isEmpty ? null : norm;
  }

  Set<String> _extractBookedSlotsFromPayload(dynamic data) {
    final booked = <String>{};
    if (data is! Map) return booked;

    final rawBooked = data['horarios_ocupados'] ??
        data['ocupados'] ??
        data['booked_slots'] ??
        data['reservas'] ??
        [];

    if (rawBooked is List) {
      for (final item in rawBooked) {
        if (item is Map) {
          final estado = (item['estado'] ?? '').toString().trim().toLowerCase();
          if (estado == 'cancelada' || estado == 'rechazada') continue;
          final s = _normalizeSlot(
            (item['hora_inicio'] ?? item['hora'] ?? item['horario'] ?? '')
                .toString(),
          );
          if (s.isNotEmpty) booked.add(s);
        } else {
          final s = _normalizeSlot(item.toString());
          if (s.isNotEmpty) booked.add(s);
        }
      }
    }

    final rawSlots = data['horarios_disponibles'] ??
        data['horarios'] ??
        data['slots'] ??
        data['disponibles'] ??
        data['items'] ??
        [];
    if (rawSlots is List) {
      for (final item in rawSlots) {
        if (item is Map && _isSlotMarkedBookedInMap(item)) {
          final s = _normalizeSlot(
            (item['hora_inicio'] ?? item['hora'] ?? item['horario'] ?? '')
                .toString(),
          );
          if (s.isNotEmpty) booked.add(s);
        }
      }
    }

    return booked;
  }

  List<String> _filterValidSlotsForSelectedService(
    List<String> rawSlots,
    Set<String> excludedBookedSlots,
  ) {
    final duration = _selectedDurationMinutes;
    final targetDay = _dayNameSpanish(selectedDate);
    final horarios = detail?.horarios ?? [];

    Map<String, dynamic>? daySchedule;
    for (final h in horarios) {
      if (h is Map && _normalizeDay(h['dia']?.toString() ?? '') == targetDay) {
        daySchedule = Map<String, dynamic>.from(h);
        break;
      }
    }

    int? closeMinutes;
    if (daySchedule != null && daySchedule['hora_cierre'] != null) {
      closeMinutes = _timeToMinutes(daySchedule['hora_cierre'].toString());
    }

    int? breakStartMinutes;
    if (daySchedule != null && daySchedule['hora_descanso'] != null) {
      breakStartMinutes =
          _timeToMinutes(daySchedule['hora_descanso'].toString());
    }

    final now = DateTime.now();
    final isToday = selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;
    final currentMinutes = now.hour * 60 + now.minute;

    return rawSlots.map(_normalizeSlot).where((slot) {
      if (slot.isEmpty || excludedBookedSlots.contains(slot)) return false;
      final startMin = _timeToMinutes(slot);
      if (startMin == null) return false;
      final endMin = startMin + duration;

      if (isToday && startMin <= currentMinutes) return false;
      if (closeMinutes != null && closeMinutes > 0 && endMin > closeMinutes) {
        return false;
      }
      if (breakStartMinutes != null &&
          breakStartMinutes > 0 &&
          startMin < (breakStartMinutes + 30) &&
          endMin > breakStartMinutes) {
        return false;
      }
      return true;
    }).toSet().toList()
      ..sort();
  }

  void _selectService(int sId) {
    if (sId <= 0) return;
    setState(() {
      selectedServiceId = selectedServiceId == sId ? null : sId;
    });
    _fetchAvailableTimes();
  }

  String? _extractBackendDetail(String body) {
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map && decoded['detail'] != null) {
        final msg = decoded['detail'].toString().trim();
        if (msg.isNotEmpty) return msg;
      }
    } catch (_) {}
    return null;
  }

  Future<void> _fetchAvailableTimes() async {
    if (shop == null || selectedServiceId == null) {
      setState(() {
        availableTimes = [];
        selectedTime = null;
        noAvailabilityMessage = null;
      });
      return;
    }

    setState(() {
      isLoadingTimes = true;
      selectedTime = null;
      availableTimes = [];
      noAvailabilityMessage = null;
    });

    final dateStr =
        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";
    final serviceId = selectedServiceId!;
    final localBooked = await _getLocalBookedSlots(shop!.id, dateStr);

    try {
      final response = await BookingFacade.fetchAvailableTimesResponse(
        shopId: shop!.id,
        dateStr: dateStr,
        serviceId: serviceId,
      );

      if (!mounted) return;
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final serverBooked = _extractBookedSlotsFromPayload(data);
        final allBooked = {...localBooked, ...serverBooked};

        dynamic rawList = const [];
        if (data is Map) {
          rawList = data['horarios_disponibles'] ??
              data['horarios'] ??
              data['slots'] ??
              data['disponibles'] ??
              data['items'] ??
              (data['data'] is Map
                  ? (data['data']['horarios_disponibles'] ??
                      data['data']['horarios'] ??
                      data['data']['slots'] ??
                      data['data']['items'] ??
                      [])
                  : (data['data'] ?? []));
        } else if (data is List) {
          rawList = data;
        }

        List<String> parsedSlots = (rawList is List ? rawList : const [])
            .map(_extractAvailableSlotString)
            .whereType<String>()
            .toList();

        if (parsedSlots.isEmpty) {
          final onlyRes = await BookingFacade.fetchAvailableTimesOnlyResponse(
            shopId: shop!.id,
            dateStr: dateStr,
            serviceId: serviceId,
          );
          if (onlyRes.statusCode == 200) {
            final onlyData = jsonDecode(onlyRes.body);
            if (onlyData is List) {
              parsedSlots = onlyData
                  .map(_extractAvailableSlotString)
                  .whereType<String>()
                  .toList();
            }
          }
        }

        final filteredSlots =
            _filterValidSlotsForSelectedService(parsedSlots, allBooked);

        if (!mounted) return;
        setState(() {
          availableTimes = filteredSlots;
          noAvailabilityMessage = filteredSlots.isEmpty
              ? "No hay horarios disponibles para la fecha y servicio seleccionados."
              : null;
          isLoadingTimes = false;
        });
      } else if (response.statusCode == 404) {
        final detailMsg = _extractBackendDetail(response.body);
        setState(() {
          availableTimes = [];
          selectedTime = null;
          noAvailabilityMessage = detailMsg ??
              "No hay horarios disponibles para este negocio en la fecha seleccionada.";
          isLoadingTimes = false;
        });
      } else {
        setState(() {
          availableTimes = [];
          selectedTime = null;
          noAvailabilityMessage =
              "No se pudieron consultar los horarios en este momento.";
          isLoadingTimes = false;
        });
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error al cargar horarios (${response.statusCode})"),
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        availableTimes = [];
        selectedTime = null;
        noAvailabilityMessage =
            "No se pudo verificar la disponibilidad por un error de conexión.";
        isLoadingTimes = false;
      });
      debugPrint("Error de conexión al buscar horarios: $e");
    }
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
      _fetchAvailableTimes();
    }
  }

  Future<void> _submitBooking() async {
    if (selectedServiceId == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Por favor selecciona un servicio y un horario disponible.",
          ),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    final dateStr =
        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";
    final chosenTime = _normalizeSlot(selectedTime!);

    final Map<String, dynamic> bodyData = {
      "negocio_id": int.tryParse(shop!.id.toString()) ?? 0,
      "servicio_id": selectedServiceId,
      "fecha": dateStr,
      "hora_inicio": chosenTime,
      "comentario": commentController.text.trim().isEmpty
          ? null
          : commentController.text.trim(),
    };

    try {
      final response = await BookingFacade.postReservation(bodyData);

      if (!mounted) return;
      setState(() => isLoading = false);

      if (response.statusCode == 200 || response.statusCode == 201) {
        await _markSlotBookedLocally(shop!.id, dateStr, chosenTime);
        if (!mounted) return;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            title: const Text("¡Reserva Exitosa!"),
            content: Text(
              "Tu cita quedó registrada para el $dateStr a las $chosenTime.\n\nEl espacio ya no aparecerá disponible.",
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context, true);
                },
                child: const Text("Aceptar"),
              ),
            ],
          ),
        );
      } else {
        if (response.statusCode == 409) {
          await _markSlotBookedLocally(shop!.id, dateStr, chosenTime);
          if (mounted) _fetchAvailableTimes();
        }

        String errorMsg = "No se pudo procesar la reserva.";
        try {
          final errorBody = jsonDecode(response.body);
          if (errorBody is Map && errorBody['detail'] != null) {
            errorMsg = errorBody['detail'].toString();
          }
        } catch (_) {}

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error: $errorMsg"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() => isLoading = false);
      debugPrint("Error al enviar la reserva: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Error de conexión al enviar la reserva."),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (shop == null) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Reservar Cita"),
          backgroundColor: primaryColor,
        ),
        body: const Center(
          child: Text("Error: No se encontró información del negocio."),
        ),
      );
    }

    final servicios = detail?.servicios ?? [];
    final dateStr =
        "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}";

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: Text(
          "Reservar en ${shop!.nombre}",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "1. Selecciona el servicio",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textMainColor,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "Selecciona un servicio para tu reserva.",
              style: TextStyle(fontSize: 12, color: textSecondaryColor),
            ),
            const SizedBox(height: 10),
            servicios.isEmpty
                ? const Text("Cargando servicios del negocio...")
                : Column(
                    children: servicios.map((servicio) {
                      final servicioMap = Map<String, dynamic>.from(
                        servicio as Map,
                      );
                      final int sId = int.tryParse(
                            (servicioMap['id_servicio'] ??
                                    servicioMap['id'] ??
                                    '0')
                                .toString(),
                          ) ??
                          0;
                      final String sName =
                          servicioMap['nombre']?.toString() ?? 'Servicio';
                      final String sDesc = ServiceDescriptionHelper.resolve(
                        raw: servicioMap,
                        serviceId: sId > 0 ? sId : null,
                        serviceName: sName,
                      );
                      final sPrice = servicioMap['precio'];
                      final duracion = servicioMap['duracion_minutos'];
                      final isSelected = selectedServiceId == sId;

                      return GestureDetector(
                        onTap: () => _selectService(sId),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: surfaceColor,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? primaryColor
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: Row(
                            children: [
                              Radio<int>(
                                value: sId,
                                groupValue: selectedServiceId,
                                activeColor: primaryColor,
                                onChanged: (_) => _selectService(sId),
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      sName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: textMainColor,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      sDesc,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        color: textSecondaryColor,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        if (sPrice != null)
                                          Text(
                                            "Precio: \$$sPrice",
                                            style: TextStyle(
                                              color: primaryColor,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        if (duracion != null) ...[
                                          const SizedBox(width: 12),
                                          Text(
                                            "$duracion min",
                                            style: TextStyle(
                                              color: textSecondaryColor,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
            const SizedBox(height: 20),
            Text(
              "2. Selecciona la fecha",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textMainColor,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: secondaryColor,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today, color: Colors.white),
              label: Text(
                "Fecha: $dateStr",
                style: const TextStyle(color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "3. Horarios disponibles",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textMainColor,
              ),
            ),
            const SizedBox(height: 10),
            if (selectedServiceId == null)
              Text(
                "Primero selecciona un servicio.",
                style: TextStyle(color: textSecondaryColor),
              )
            else if (isLoadingTimes)
              CircularProgressIndicator(color: primaryColor)
            else if (availableTimes.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: surfaceColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: primaryColor.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.event_busy, color: primaryColor, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        noAvailabilityMessage ??
                            "No hay horarios disponibles para esta fecha.",
                        style: TextStyle(
                          color: textMainColor,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: availableTimes.map((timeStr) {
                  final isSelectedTime = selectedTime == timeStr;
                  return ChoiceChip(
                    label: Text(timeStr),
                    selected: isSelectedTime,
                    selectedColor: primaryColor,
                    labelStyle: TextStyle(
                      color: isSelectedTime ? Colors.white : textMainColor,
                      fontWeight:
                          isSelectedTime ? FontWeight.bold : FontWeight.normal,
                    ),
                    onSelected: (_) {
                      setState(() => selectedTime = timeStr);
                    },
                  );
                }).toList(),
              ),
            const SizedBox(height: 20),
            Text(
              "4. Comentario adicional (Opcional)",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: textMainColor,
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: commentController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: "Ej. Notas para el negocio...",
                filled: true,
                fillColor: surfaceColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: isLoading ? null : _submitBooking,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Confirmar y Guardar Reserva",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}