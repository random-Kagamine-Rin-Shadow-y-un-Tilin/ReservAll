class ServiceDescriptionHelper {
  static String resolve({
    Map<String, dynamic>? raw,
    int? serviceId,
    String? serviceName,
    String? currentDescription,
  }) {
    if (raw != null) {
      final nestedService = raw['servicio'] is Map<String, dynamic>
          ? raw['servicio'] as Map<String, dynamic>
          : null;

      final candidate =
          raw['descripcion'] ??
          raw['description'] ??
          raw['detalle'] ??
          nestedService?['descripcion'] ??
          nestedService?['description'];

      if (candidate != null) {
        final cleaned = candidate.toString().trim();
        if (cleaned.isNotEmpty && cleaned.toLowerCase() != 'null') {
          return cleaned;
        }
      }
    }

    if (currentDescription != null) {
      final cleanedCurrent = currentDescription.trim();
      final lowerCurrent = cleanedCurrent.toLowerCase();
      if (cleanedCurrent.isNotEmpty &&
          lowerCurrent != 'null' &&
          lowerCurrent != 'sin descripción' &&
          lowerCurrent != 'sin descripción disponible.') {
        return cleanedCurrent;
      }
    }

    return 'Sin descripción disponible.';
  }
}