import 'package:flutter/material.dart';
import '../../models/shop.dart';
import '../../services/api_service.dart';
import '../../services/favorites_service.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  bool isLoading = true;
  List<Shop> favorites = [];

  final Color primaryColor = const Color(0xFFE2725B);
  final Color secondaryColor = const Color(0xFF2A9D8F);
  final Color backgroundColor = const Color(0xFFFAF6F1);
  final Color surfaceColor = const Color(0xFFFFFFFF);
  final Color textMainColor = const Color(0xFF2B2118);
  final Color textSecondaryColor = const Color(0xFF7A7267);

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  String? _buildAddressFromDetail(ShopDetail shopDetail, Shop fallbackShop) {
    final address = shopDetail.direccion;
    if (address != null) {
      final street = [
        address['direccion_calle'],
        address['numero_local'],
        address['numero_interior'],
      ]
          .where((v) => v != null && v.toString().trim().isNotEmpty)
          .map((v) => v.toString().trim())
          .join(' ');
      final city = address['ciudad']?.toString().trim();
      final state = address['estado']?.toString().trim();

      final parts = <String>[];
      if (street.isNotEmpty) parts.add(street);
      if (city != null && city.isNotEmpty) parts.add(city);
      if (state != null && state.isNotEmpty) parts.add(state);

      if (parts.isNotEmpty) return parts.join(', ');
    }

    final raw = fallbackShop.direccion?.trim() ?? '';
    if (raw.isNotEmpty) return raw;

    final rawCity = fallbackShop.ciudad?.trim() ?? '';
    return rawCity.isEmpty ? null : rawCity;
  }

  Shop _mergeShop(Shop base, ShopDetail detail) {
    final incoming = detail.resolvedShop;

    final cleanIncomingImg = incoming.imagenNegocio?.trim();
    final cleanBaseImg = base.imagenNegocio?.trim();
    final resolvedImg = (cleanIncomingImg != null &&
            cleanIncomingImg.isNotEmpty &&
            cleanIncomingImg.toLowerCase() != 'null')
        ? cleanIncomingImg
        : cleanBaseImg;

    final formattedAddress = _buildAddressFromDetail(detail, incoming);
    final cleanIncomingDir = incoming.direccion?.trim();
    final cleanBaseDir = base.direccion?.trim();
    final resolvedAddress = formattedAddress ??
        ((cleanIncomingDir != null && cleanIncomingDir.isNotEmpty)
            ? cleanIncomingDir
            : cleanBaseDir);

    final cleanCat = incoming.categoriaNegocio.trim().isNotEmpty
        ? incoming.categoriaNegocio.trim()
        : base.categoriaNegocio.trim();

    final cleanDesc = incoming.descripcion.trim().isNotEmpty
        ? incoming.descripcion.trim()
        : base.descripcion.trim();

    final cleanName = incoming.nombre.trim().isNotEmpty
        ? incoming.nombre.trim()
        : base.nombre.trim();

    final resolvedCity =
        (incoming.ciudad != null && incoming.ciudad!.trim().isNotEmpty)
            ? incoming.ciudad!.trim()
            : base.ciudad;

    return Shop.fromJson({
      'id': incoming.id,
      'nombre': cleanName,
      'categoria_negocio': cleanCat,
      'categoria': cleanCat,
      'descripcion': cleanDesc,
      'direccion': resolvedAddress,
      'ciudad': resolvedCity,
      'imagen_negocio': resolvedImg,
      'imagenNegocio': resolvedImg,
      'precio_minimo': incoming.precioMinimo ?? base.precioMinimo,
      'precio_maximo': incoming.precioMaximo ?? base.precioMaximo,
      'valoracion': incoming.valoracion ?? base.valoracion,
      'distancia_km': incoming.distanciaKm ?? base.distanciaKm,
      'latitud': incoming.latitud ?? base.latitud,
      'longitud': incoming.longitud ?? base.longitud,
    });
  }

  Future<void> _loadFavorites() async {
    setState(() => isLoading = true);
    final savedItems = await FavoritesService.getFavorites();

    final enriched = await Future.wait(
      savedItems.map((item) async {
        try {
          final detail = await fetchShopDetail(item.id);
          return _mergeShop(item, detail);
        } catch (_) {
          return item;
        }
      }),
    );

    if (!mounted) return;
    setState(() {
      favorites = enriched;
      isLoading = false;
    });
  }

  Future<void> _removeItem(Shop shop) async {
    await FavoritesService.removeFavorite(shop);
    if (!mounted) return;
    setState(() {
      favorites.removeWhere((item) => item.id.toString() == shop.id.toString());
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('"${shop.nombre}" se quitó de favoritos.'),
        backgroundColor: textMainColor,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  String _resolveImageUrl(dynamic rawImage) {
    if (rawImage == null) return '';
    final img = rawImage.toString().trim();
    if (img.isEmpty || img.toLowerCase() == 'null') return '';
    if (img.startsWith('http://') || img.startsWith('https://')) return img;
    if (img.startsWith('/')) return '$baseUrl$img';
    return '$baseUrl/static/$img';
  }

  String _priceLabel(Shop shop) {
    if (shop.precioMinimo == null && shop.precioMaximo == null) {
      return '';
    }
    if (shop.precioMinimo != null &&
        shop.precioMaximo != null &&
        shop.precioMinimo != shop.precioMaximo) {
      return '\$${shop.precioMinimo!.toStringAsFixed(0)} - '
          '\$${shop.precioMaximo!.toStringAsFixed(0)}';
    }
    final value = shop.precioMinimo ?? shop.precioMaximo!;
    return 'Desde \$${value.toStringAsFixed(0)}';
  }

  String _distanceLabel(Shop shop) {
    final dist = shop.distanciaKm;
    if (dist == null) return '';
    if (dist < 1.0) {
      return '${(dist * 1000).round()} m';
    }
    return '${dist.toStringAsFixed(1)} km';
  }

  Widget _placeholderBox() {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        color: secondaryColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(Icons.storefront, color: secondaryColor, size: 30),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Negocios Favoritos',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: isLoading
          ? Center(child: CircularProgressIndicator(color: primaryColor))
          : favorites.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.favorite_border,
                          size: 56,
                          color: textSecondaryColor,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Aún no tienes negocios favoritos',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: textMainColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Guarda tus lugares favoritos desde el detalle de un negocio para tenerlos a la mano.',
                          style: TextStyle(
                            fontSize: 13.5,
                            color: textSecondaryColor,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryColor,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            Navigator.pushNamed(context, '/business');
                          },
                          icon: const Icon(Icons.storefront),
                          label: const Text(
                            'Explorar negocios',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : RefreshIndicator(
                  color: primaryColor,
                  onRefresh: _loadFavorites,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      final shop = favorites[index];
                      final imageUrl = _resolveImageUrl(shop.imagenNegocio);
                      final priceText = _priceLabel(shop);
                      final distanceText = _distanceLabel(shop);
                      final addressText =
                          (shop.direccion != null && shop.direccion!.trim().isNotEmpty)
                              ? shop.direccion!.trim()
                              : (shop.ciudad != null && shop.ciudad!.trim().isNotEmpty
                                  ? shop.ciudad!.trim()
                                  : shop.descripcion.trim());

                      return Card(
                        color: surfaceColor,
                        elevation: 0,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                          side: BorderSide(
                            color: textSecondaryColor.withValues(alpha: 0.14),
                          ),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () async {
                            await Navigator.pushNamed(
                              context,
                              '/businessDetail',
                              arguments: shop,
                            );
                            if (mounted) _loadFavorites();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: imageUrl.isNotEmpty
                                      ? Image.network(
                                          imageUrl,
                                          width: 68,
                                          height: 68,
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, _, _) =>
                                              _placeholderBox(),
                                        )
                                      : _placeholderBox(),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              shop.nombre,
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                                color: textMainColor,
                                              ),
                                            ),
                                          ),
                                          if (shop.valoracion != null)
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                  Icons.star,
                                                  size: 16,
                                                  color: Colors.amber,
                                                ),
                                                const SizedBox(width: 2),
                                                Text(
                                                  shop.valoracion!
                                                      .toStringAsFixed(1),
                                                  style: TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.bold,
                                                    color: textMainColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          if (shop.categoriaNegocio
                                              .trim()
                                              .isNotEmpty)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 8,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                color: secondaryColor
                                                    .withValues(alpha: 0.14),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Text(
                                                shop.categoriaNegocio.trim(),
                                                style: TextStyle(
                                                  fontSize: 11.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: secondaryColor,
                                                ),
                                              ),
                                            ),
                                          if (priceText.isNotEmpty)
                                            Text(
                                              priceText,
                                              style: TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w700,
                                                color: primaryColor,
                                              ),
                                            ),
                                          if (distanceText.isNotEmpty)
                                            Text(
                                              distanceText,
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: textSecondaryColor,
                                              ),
                                            ),
                                        ],
                                      ),
                                      if (addressText.isNotEmpty) ...[
                                        const SizedBox(height: 6),
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Icon(
                                              Icons.location_on_outlined,
                                              size: 15,
                                              color: textSecondaryColor,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                addressText,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  fontSize: 12.5,
                                                  color: textSecondaryColor,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                IconButton(
                                  tooltip: 'Quitar de favoritos',
                                  icon: Icon(
                                    Icons.favorite,
                                    color: primaryColor,
                                  ),
                                  onPressed: () => _removeItem(shop),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}