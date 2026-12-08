import 'package:flutter/material.dart';

/// Challenge hero banner.
///
/// 361x172, r16, with full-bleed thumbnail cover.
/// If [child] is null, renders only the thumbnail image with no text or card.
class ChallengeHeroBanner extends StatelessWidget {
  static const String defaultAsset = 'assets/images/challenge_banner.png';
  static const double height = 172;

  final EdgeInsets contentPadding;
  final Widget? child;
  final String? thumbnailUrl;

  const ChallengeHeroBanner({
    super.key,
    this.contentPadding = EdgeInsets.zero,
    this.child,
    this.thumbnailUrl,
  });

  Widget _buildImage() {
    final thumb = thumbnailUrl?.trim();

    if (thumb != null && thumb.isNotEmpty) {
      if (thumb.startsWith('http://') || thumb.startsWith('https://')) {
        return Image.network(
          thumb,
          fit: BoxFit.cover,
          alignment: Alignment.center,
          errorBuilder: (context, error, stackTrace) =>
              Image.asset(defaultAsset, fit: BoxFit.cover),
        );
      }
      return Image.asset(
        thumb,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) =>
            Image.asset(defaultAsset, fit: BoxFit.cover),
      );
    }

    return Image.asset(
      defaultAsset,
      fit: BoxFit.cover,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFFBE3E5),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          _buildImage(),
          if (child != null)
            Padding(
              padding: contentPadding,
              child: child!,
            ),
        ],
      ),
    );
  }
}
