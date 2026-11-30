import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '/services/api_service.dart';

class BookingFacade {
  static String normalizeSlot(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return '';
    final timePart = trimmed.contains('T') ? trimmed.split('T').last : trimmed;
    final parts = timePart.split(':');
    if (parts.length >= 2) {
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      if (h != null && m != null) {
        return "${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}";
      }
    }
    return timePart.length >= 5 ? timePart.substring(0, 5) : timePart;
  }

  static String _bookedSlotsKey(
    dynamic shopId,
    String dateStr, {
    int? serviceId,
  }) =>
      serviceId != null
          ? 'srln_booked_slots_${shopId}_${serviceId}_$dateStr'
          : 'srln_booked_slots_${shopId}_$dateStr';

  static Future<Set<String>> getLocalBookedSlots(
    dynamic shopId,
    String dateStr, {
    int? serviceId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(
      _bookedSlotsKey(shopId, dateStr, serviceId: serviceId),
    );
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .map((e) => normalizeSlot(e.toString()))
            .where((s) => s.isNotEmpty)
            .toSet();
      }
    } catch (_) {}
    return {};
  }

  static Future<void> markSlotBookedLocally(
    dynamic shopId,
    String dateStr,
    String slot, {
    int? serviceId,
  }) async {
    final normalized = normalizeSlot(slot);
    if (normalized.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final existing = await getLocalBookedSlots(
      shopId,
      dateStr,
      serviceId: serviceId,
    );
    existing.add(normalized);
    await prefs.setString(
      _bookedSlotsKey(shopId, dateStr, serviceId: serviceId),
      jsonEncode(existing.toList()),
    );
  }

  static Future<http.Response> fetchAvailableTimesResponse({
    required dynamic shopId,
    required String dateStr,
    required int serviceId,
  }) async {
    final url =
        "$baseUrl/client/$shopId/available-times?fecha=$dateStr&servicio_id=$serviceId";
    final response = await http.get(
      Uri.parse(url),
      headers: {"accept": "application/json", "x-api-key": apiKey},
    );
    debugPrint(
      "Available times [$url] -> ${response.statusCode}: ${response.body}",
    );
    return response;
  }

  static Future<http.Response> fetchAvailableTimesOnlyResponse({
    required dynamic shopId,
    required String dateStr,
    required int serviceId,
  }) async {
    final onlyUrl =
        "$baseUrl/client/$shopId/available-times-only?fecha=$dateStr&servicio_id=$serviceId";
    return http.get(
      Uri.parse(onlyUrl),
      headers: {"accept": "application/json", "x-api-key": apiKey},
    );
  }

  static Future<http.Response> postReservation(
    Map<String, dynamic> bodyData, {
    int? serviceId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final String? sessionCookie = prefs.getString('session_cookie');

    final payload = Map<String, dynamic>.from(bodyData);
    payload.remove('servicios_ids');
    if (serviceId != null) {
      payload['servicio_id'] = serviceId;
    }

    final Map<String, String> headers = {
      "accept": "application/json",
      "Content-Type": "application/json",
      "x-api-key": apiKey,
    };

    if (sessionCookie != null && sessionCookie.isNotEmpty) {
      headers["Cookie"] = sessionCookie;
    }

    return http.post(
      Uri.parse("$baseUrl/client/reservations"),
      headers: headers,
      body: jsonEncode(payload),
    );
  }
}