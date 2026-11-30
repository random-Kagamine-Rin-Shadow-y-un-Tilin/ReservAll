import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/shop.dart';

class FavoritesService {
  static const String _baseKey = 'srln_local_favorites_v1';

  static Future<String> _storageKey() async {
    final prefs = await SharedPreferences.getInstance();
    final email =
        (prefs.getString('user_email') ??
                prefs.getString('correo') ??
                prefs.getString('last_logged_email') ??
                'default')
            .trim()
            .toLowerCase();
    return '${_baseKey}_$email';
  }

  static String _shopKey(Shop shop) {
    final dynamic dynShop = shop;
    dynamic rawId;
    try {
      rawId = dynShop.id ?? dynShop.idNegocio ?? dynShop.id_negocio;
    } catch (_) {
      rawId = null;
    }

    final cleanId = rawId?.toString().trim() ?? '';
    if (cleanId.isNotEmpty && cleanId.toLowerCase() != 'null') {
      return cleanId;
    }
    return shop.nombre.trim().toLowerCase();
  }

  static Map<String, dynamic> _shopToMap(Shop shop) {
    final dynamic dynShop = shop;
    dynamic rawId;
    try {
      rawId = dynShop.id ?? dynShop.idNegocio ?? dynShop.id_negocio;
    } catch (_) {
      rawId = null;
    }

    final key = _shopKey(shop);
    final map = <String, dynamic>{
      'id': rawId ?? key,
      'id_negocio': rawId ?? key,
      'nombre': shop.nombre.trim(),
    };

    if (shop.direccion != null && shop.direccion!.trim().isNotEmpty) {
      map['direccion'] = shop.direccion!.trim();
    }
    if (shop.ciudad != null && shop.ciudad!.trim().isNotEmpty) {
      map['ciudad'] = shop.ciudad!.trim();
    }
    if (shop.descripcion.trim().isNotEmpty) {
      map['descripcion'] = shop.descripcion.trim();
    }
    if (shop.imagenNegocio != null && shop.imagenNegocio!.trim().isNotEmpty) {
      map['imagenNegocio'] = shop.imagenNegocio!.trim();
    }

    try {
      if (dynShop.latitud != null) map['latitud'] = dynShop.latitud;
      if (dynShop.longitud != null) map['longitud'] = dynShop.longitud;
    } catch (_) {}

    return map;
  }

  static Future<List<Map<String, dynamic>>> getFavoritesRaw() async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _storageKey();
    final raw = prefs.getString(key);
    if (raw == null || raw.trim().isEmpty) return [];

    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType()
            .map((item) => Map<String, dynamic>.from(item))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  static Future<List<Shop>> getFavorites() async {
    final rawList = await getFavoritesRaw();
    return rawList.map((map) => Shop.fromJson(map)).toList();
  }

  static Future<bool> isFavorite(Shop shop) async {
    final targetId = _shopKey(shop);
    final list = await getFavoritesRaw();
    return list.any((item) {
      final itemId = (item['id'] ?? item['id_negocio'] ?? item['nombre'] ?? '')
          .toString()
          .trim();
      return itemId == targetId;
    });
  }

  static Future<bool> toggleFavorite(Shop shop) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _storageKey();
    final list = await getFavoritesRaw();
    final targetId = _shopKey(shop);

    final index = list.indexWhere((item) {
      final itemId = (item['id'] ?? item['id_negocio'] ?? item['nombre'] ?? '')
          .toString()
          .trim();
      return itemId == targetId;
    });

    bool nowFavorite;
    if (index >= 0) {
      list.removeAt(index);
      nowFavorite = false;
    } else {
      list.insert(0, _shopToMap(shop));
      nowFavorite = true;
    }

    await prefs.setString(key, jsonEncode(list));
    return nowFavorite;
  }

  static Future<void> removeFavorite(Shop shop) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _storageKey();
    final list = await getFavoritesRaw();
    final targetId = _shopKey(shop);

    list.removeWhere((item) {
      final itemId = (item['id'] ?? item['id_negocio'] ?? item['nombre'] ?? '')
          .toString()
          .trim();
      return itemId == targetId;
    });

    await prefs.setString(key, jsonEncode(list));
  }
}
