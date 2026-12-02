import 'package:flutter/material.dart';
import '../models/service.dart';
import 'service_item.dart';

/// Two-row service categories that scroll horizontally (like the Grab app).
/// Five columns fit on screen; the rest is revealed by swiping left/right,
/// and the page indicator below follows the scroll position.
class ServiceGrid extends StatefulWidget {
  const ServiceGrid({super.key});

  /// Listed column by column: [top, bottom, top, bottom, ...]
  static const List<Service> services = [
    Service(title: 'Transport', assetPath: 'assets/icons/transport.png', fallbackIcon: Icons.directions_car),
    Service(title: 'Food', assetPath: 'assets/icons/food.png', fallbackIcon: Icons.restaurant),
    Service(title: 'Express', assetPath: 'assets/icons/express.png', fallbackIcon: Icons.local_shipping),
    // GoNow uses the corrected green tuk-tuk + red location-pin icon.
    Service(title: 'GoNow', assetPath: 'assets/icons/gonow.png', fallbackIcon: Icons.electric_rickshaw),
    Service(title: 'Mart', assetPath: 'assets/icons/mart.png', fallbackIcon: Icons.shopping_basket),
    Service(title: 'Mall', assetPath: 'assets/icons/mall.png', fallbackIcon: Icons.shopping_bag),
    Service(title: 'Nham24', assetPath: 'assets/icons/nham24.png', fallbackIcon: Icons.delivery_dining),
    Service(title: 'Ride later', assetPath: 'assets/icons/ride_later.png', fallbackIcon: Icons.event),
    Service(title: 'TukTuk', assetPath: 'assets/icons/tuktuk.png', fallbackIcon: Icons.electric_rickshaw),
    Service(title: 'Car', assetPath: 'assets/icons/car.png', fallbackIcon: Icons.directions_car_filled),
    Service(title: 'Bike', assetPath: 'assets/icons/bike.png', fallbackIcon: Icons.two_wheeler),
    Service(title: 'Map', assetPath: 'assets/icons/map.png', fallbackIcon: Icons.map),
    Service(title: 'Gifts', assetPath: 'assets/icons/gifts.png', fallbackIcon: Icons.card_giftcard),
    Service(title: 'All', assetPath: 'assets/icons/all.png', fallbackIcon: Icons.apps),
  ];

  @override
  State<ServiceGrid> createState() => _ServiceGridState();
}

class _ServiceGridState extends State<ServiceGrid> {
  static const int _visibleColumns = 5;
  static const double _rowSpacing = 22;

  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Snap to the start or the end when the user lifts their finger.
  bool _onScrollEnd(ScrollEndNotification n) {
    if (n.metrics.axis != Axis.horizontal || !_controller.hasClients) {
      return false;
    }
    final max = _controller.position.maxScrollExtent;
    final target = _controller.offset > max / 2 ? max : 0.0;
    if ((_controller.offset - target).abs() > 1) {
      _controller.animateTo(
        target,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final services = ServiceGrid.services;
    final columnCount = (services.length / 2).ceil();

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = constraints.maxWidth / _visibleColumns;
        final itemHeight = itemWidth / 0.82;

        return Column(
          children: [
            SizedBox(
              height: itemHeight * 2 + _rowSpacing,
              child: NotificationListener<ScrollEndNotification>(
                onNotification: _onScrollEnd,
                child: ListView.builder(
                  controller: _controller,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: columnCount,
                  itemBuilder: (context, col) {
                    final top = services[col * 2];
                    final bottomIndex = col * 2 + 1;
                    return SizedBox(
                      width: itemWidth,
                      child: Column(
                        children: [
                          SizedBox(
                            height: itemHeight,
                            child: ServiceItem(service: top),
                          ),
                          const SizedBox(height: _rowSpacing),
                          SizedBox(
                            height: itemHeight,
                            child: bottomIndex < services.length
                                ? ServiceItem(service: services[bottomIndex])
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 14),
            _PageIndicator(controller: _controller),
          ],
        );
      },
    );
  }
}

/// Small dot + long pill that animates with the horizontal scroll position.
class _PageIndicator extends StatelessWidget {
  final ScrollController controller;

  const _PageIndicator({required this.controller});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        double progress = 0;
        if (controller.hasClients &&
            controller.position.hasContentDimensions &&
            controller.position.maxScrollExtent > 0) {
          progress =
              (controller.offset / controller.position.maxScrollExtent)
                  .clamp(0.0, 1.0);
        }
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _dot(1 - progress),
            const SizedBox(width: 4),
            _dot(progress),
          ],
        );
      },
    );
  }

  Widget _dot(double active) {
    return Container(
      width: 6 + 22 * active,
      height: 6,
      decoration: BoxDecoration(
        color: Color.lerp(Colors.black26, Colors.black87, active),
        borderRadius: BorderRadius.circular(3),
      ),
    );
  }
}
