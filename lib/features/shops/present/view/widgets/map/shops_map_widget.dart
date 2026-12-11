import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../domain/entities/shop_entity.dart';

/// خريطة داكنة تعرض مواقع المحلات والمزارع مع التحكم في الطبقات والموقع.
class ShopsMapWidget extends StatelessWidget {
  const ShopsMapWidget({
    super.key,
    required this.shops,
    required this.onShowToast,
  });

  final List<ShopEntity> shops;
  final void Function(String) onShowToast;

  static const LatLng _egyptCenter = LatLng(26.8, 30.8);
  static const double _defaultZoom = 6;

  @override
  Widget build(BuildContext context) {
    final points = _buildMarkers(context);
    final center = points.isNotEmpty ? points.first.point : _egyptCenter;

    return ClipRRect(
      borderRadius: .circular(12.r),
      child: SizedBox(
        height: 320.h,
        width: double.infinity,
        child: Stack(
          children: [
            FlutterMap(
              options: MapOptions(
                initialCenter: center,
                initialZoom: _defaultZoom,
                minZoom: 4,
                maxZoom: 18,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                  subdomains: const ['a', 'b', 'c', 'd'],
                  userAgentPackageName: 'com.greensouq.app',
                ),
                MarkerLayer(markers: points),
              ],
            ),
            Positioned(
              top: 12.h,
              right: 12.w,
              child: _MapButton(
                icon: Icons.layers_outlined,
                tooltip: 'طبقات الخريطة',
                onTap: () => onShowToast('طبقات الخريطة'),
              ),
            ),
            Positioned(
              top: 12.h,
              left: 12.w,
              child: _MapButton(
                icon: Icons.my_location,
                tooltip: 'إعادة تركيز الموقع',
                onTap: () => onShowToast('إعادة تركيز الموقع'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Marker> _buildMarkers(BuildContext context) {
    final markers = <Marker>[];
    for (final shop in shops) {
      final lat = double.tryParse(shop.latitude ?? '');
      final lng = double.tryParse(shop.longitude ?? '');
      if (lat == null || lng == null) {
        continue;
      }
      markers.add(
        Marker(
          point: LatLng(lat, lng),
          width: 36.r,
          height: 36.r,
          child: Container(
            decoration: BoxDecoration(
              color: context.colorScheme.tertiary,
              shape: .circle,
              border: Border.all(
                color: context.colorScheme.onTertiary,
                width: 2.r,
              ),
            ),
            child: Icon(
              Icons.storefront,
              size: 18.r,
              color: context.colorScheme.onTertiary,
            ),
          ),
        ),
      );
    }
    return markers;
  }
}

class _MapButton extends StatelessWidget {
  const _MapButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: FloatingActionButton.small(
        heroTag: tooltip,
        backgroundColor: context.colorScheme.surfaceContainerHigh,
        foregroundColor: context.colorScheme.primary,
        onPressed: onTap,
        child: Icon(icon, size: 18.r),
      ),
    );
  }
}
