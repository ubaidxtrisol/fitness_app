import 'package:flutter/material.dart';

/// The pink program artwork used behind both hero banners.
///
/// Figma 10:509 (node 10:729) and 11:738 (node 11:958) share one image fill,
/// 361x172 with a 16 radius; only the overlaid copy differs.
class WorkoutHeroBanner extends StatelessWidget {
  static const String defaultAsset = 'assets/images/program_banner.png';

  final double height;
  final EdgeInsets contentPadding;
  final Widget child;
  final String? thumbnailUrl;
  final String? imageUrl;
  final String? assetPath;

  const WorkoutHeroBanner({
    super.key,
    this.height = 172,
    required this.contentPadding,
    this.thumbnailUrl,
    this.imageUrl,
    this.assetPath,
    required this.child,
  });

  String? get _resolvedImageUrl {
    final thumb = thumbnailUrl?.trim();
    if (thumb != null && thumb.isNotEmpty) return thumb;
    final img = imageUrl?.trim();
    if (img != null && img.isNotEmpty) return img;
    final asset = assetPath?.trim();
    if (asset != null && asset.isNotEmpty && asset != defaultAsset) {
      return asset;
    }
    return null;
  }

  Widget _buildImage() {
    final source = _resolvedImageUrl;

    if (source == null) {
      return Image.asset(defaultAsset, fit: BoxFit.cover);
    }

    if (source.startsWith('http://') || source.startsWith('https://')) {
      return Image.network(
        source,
        fit: BoxFit.cover,
        alignment: Alignment.center,
        errorBuilder: (context, error, stackTrace) =>
            Image.asset(defaultAsset, fit: BoxFit.cover),
      );
    }

    return Image.asset(
      source,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) =>
          Image.asset(defaultAsset, fit: BoxFit.cover),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: height,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: const Color(0xFFF7EBE8),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Full-bleed background image covering the entire card
              _buildImage(),

              // Text content overlaid on the left side
              Padding(
                padding: contentPadding,
                child: Align(
                  alignment: Alignment.topLeft,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: constraints.maxWidth * 0.55,
                    ),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
