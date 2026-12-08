import 'package:fitness_app/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Shared chrome for the player screens with a clean white background and
/// a top navigation bar.
class PlayerScaffold extends StatelessWidget {
  final Widget? backdrop;
  final Widget child;
  final VoidCallback? onBack;
  final bool showBack;
  final String? title;
  final Widget? trailing;

  const PlayerScaffold({
    super.key,
    this.backdrop,
    required this.child,
    this.onBack,
    this.showBack = true,
    this.title,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final hasHeader = showBack || title != null || trailing != null;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: hasHeader
          ? AppBar(
              backgroundColor: Colors.white,
              elevation: 0,
              scrolledUnderElevation: 0,
              toolbarHeight: 48,
              leadingWidth: 54,
              leading: showBack
                  ? Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Center(
                        child: GestureDetector(
                          onTap: onBack ?? () => Navigator.of(context).pop(),
                          child: Container(
                            width: 34,
                            height: 34,
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: const Color(0xFFEEEEEE),
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x10000000),
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: SvgPicture.asset(
                              'assets/svgs/arrow.svg',
                              width: 20,
                              height: 20,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              centerTitle: true,
              title: title != null
                  ? Text(
                      title!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    )
                  : null,
              actions: [
                if (trailing != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: Center(child: trailing),
                  ),
              ],
            )
          : null,
      body: Stack(
        fit: StackFit.expand,
        children: [
          ?backdrop,
          child,
        ],
      ),
    );
  }
}

/// The white card sheet both the ready and player screens sit on.
class PlayerSheet extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const PlayerSheet({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8E8EE), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0E000000),
            blurRadius: 20,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}
