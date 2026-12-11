import 'package:material_ui/material_ui.dart';

class AdSenseWidget extends StatelessWidget {
  final String adClient;
  final String adSlot;
  final double minHeight;
  final bool adTest;
  final bool responsive;

  const AdSenseWidget({
    super.key,
    required this.adClient,
    required this.adSlot,
    this.minHeight = 90,
    this.adTest = false,
    this.responsive = true,
  });

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
