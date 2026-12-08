import 'package:fitness_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

/// Plays the exercise clip full-bleed behind the player UI.
///
/// Kept for surfaces that genuinely want an edge-to-edge fill. The player and
/// the ready screen use [VideoBanner] instead: cropping a 16:9 clip to a phone's
/// 9:19.5 frame throws away most of the exercise.
class VideoBackdrop extends StatelessWidget {
  final VideoPlayerController? controller;
  final bool isReady;
  final String fallbackAsset;

  const VideoBackdrop({
    super.key,
    required this.controller,
    required this.isReady,
    this.fallbackAsset = 'assets/images/player_model.png',
  });

  @override
  Widget build(BuildContext context) {
    if (controller == null || !isReady) {
      return Image.asset(fallbackAsset, fit: BoxFit.cover);
    }

    final size = controller!.value.size;

    // FittedBox + a natural-size SizedBox is the standard way to make a video
    // behave like BoxFit.cover; VideoPlayer alone always stretches.
    return FittedBox(
      fit: BoxFit.cover,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: size.width == 0 ? 1 : size.width,
        height: size.height == 0 ? 1 : size.height,
        child: VideoPlayer(controller!),
      ),
    );
  }
}

/// The exercise clip in a rounded banner with high-quality aspect-ratio fitting.
class VideoBanner extends StatelessWidget {
  final VideoPlayerController? controller;
  final bool isReady;
  final String? thumbnailUrl;
  final String fallbackAsset;
  final double? height;
  final double maxHeight;
  final double borderRadius;
  final VoidCallback? onFullscreen;

  const VideoBanner({
    super.key,
    required this.controller,
    required this.isReady,
    this.thumbnailUrl,
    this.fallbackAsset = 'assets/images/player_model.png',
    this.height,
    this.maxHeight = 320,
    this.borderRadius = 20,
    this.onFullscreen,
  });

  @override
  Widget build(BuildContext context) {
    final player = controller;
    final ready = player != null && isReady && player.value.isInitialized;
    final bannerHeight = height ?? maxHeight;

    return Center(
      child: Container(
        width: double.infinity,
        height: bannerHeight,
        decoration: BoxDecoration(
          color: const Color(0xFF101014),
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: const Color(0xFFE5E5EA), width: 1),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 16,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(borderRadius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // When ready: render video at its exact native aspect ratio without stretching
              if (ready) ...[
                Center(
                  child: AspectRatio(
                    aspectRatio: player.value.aspectRatio > 0
                        ? player.value.aspectRatio
                        : 16 / 9,
                    child: VideoPlayer(player),
                  ),
                ),
                if (player.value.isBuffering)
                  const Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2.8,
                      color: AppColors.primary,
                    ),
                  ),
              ] else ...[
                // When loading / not ready: show exercise thumbnail or fallback image
                if (thumbnailUrl != null && thumbnailUrl!.isNotEmpty)
                  Image.network(
                    thumbnailUrl!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) =>
                        Image.asset(fallbackAsset, fit: BoxFit.cover),
                  )
                else
                  Image.asset(fallbackAsset, fit: BoxFit.cover),

                // Frosted dark overlay
                ColoredBox(color: Colors.black.withValues(alpha: 0.35)),

                // Polished centered spinner so user knows video is loading
                Center(
                  child: Container(
                    width: 50,
                    height: 50,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: const CircularProgressIndicator(
                      strokeWidth: 2.8,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],

              // Fullscreen toggle button
              if (onFullscreen != null)
                Positioned(
                  right: 12,
                  bottom: 12,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onFullscreen,
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.fullscreen_rounded,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
