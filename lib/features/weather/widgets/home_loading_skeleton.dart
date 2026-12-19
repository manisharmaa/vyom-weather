import 'package:flutter/material.dart';
import 'package:viom/core/theme/app_spacing.dart';

/// Skeleton loading view matching the Stitch Home dashboard card geometry.
class HomeLoadingSkeleton extends StatefulWidget {
  /// Creates a [HomeLoadingSkeleton].
  const HomeLoadingSkeleton({super.key});

  @override
  State<HomeLoadingSkeleton> createState() => _HomeLoadingSkeletonState();
}

class _HomeLoadingSkeletonState extends State<HomeLoadingSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final pulseColor = Color.lerp(
          scheme.surfaceContainer,
          scheme.surfaceContainerHighest,
          _controller.value,
        )!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Hero skeleton
            Container(
              height: 204,
              decoration: BoxDecoration(
                color: pulseColor,
                borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                border: Border.all(color: scheme.outlineVariant),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            // Hourly strip skeleton
            SizedBox(
              height: 108,
              child: Row(
                children: List<Widget>.generate(4, (index) {
                  return Expanded(
                    child: Container(
                      margin: EdgeInsets.only(
                        right: index < 3 ? AppSpacing.gutterSm : 0,
                      ),
                      decoration: BoxDecoration(
                        color: pulseColor,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: AppSpacing.gutterXl),
            // Conditions 2x2 skeleton
            for (var row = 0; row < 2; row++) ...<Widget>[
              if (row > 0) const SizedBox(height: AppSpacing.gutterMd),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        color: pulseColor,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.gutterMd),
                  Expanded(
                    child: Container(
                      height: 110,
                      decoration: BoxDecoration(
                        color: pulseColor,
                        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        );
      },
    );
  }
}
