import 'package:flutter/material.dart';
import 'package:wm_ui/wm_ui.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Skeleton(
        semanticLabel: 'Loading your dashboard',
        child: Column(
          spacing: WmSpacing.lg,
          children: [
            Row(
              children: [
                SkeletonBox.circle(40),
                SizedBox(width: WmSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: 90, height: 14),
                      SizedBox(height: WmSpacing.xs),
                      SkeletonBox(width: 140, height: 12),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: WmSpacing.lg),
            const SkeletonBox(height: 72, radius: WmRadius.card),

            // Activity rows
            _RowSkeleton(),
            _RowSkeleton(),
            _RowSkeleton(),
            _RowSkeleton(),
            _RowSkeleton(),
            _RowSkeleton(),
          ],
        ),
      ),
    );
  }
}

class _RowSkeleton extends StatelessWidget {
  const _RowSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: WmSpacing.md),
      child: Row(
        children: [
          SkeletonBox.circle(40),
          SizedBox(width: WmSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: 140, height: 14),
                SizedBox(height: WmSpacing.xs),
                SkeletonBox(width: 90, height: 12),
              ],
            ),
          ),
          SizedBox(width: WmSpacing.md),
          SkeletonBox(width: 60, height: 14),
        ],
      ),
    );
  }
}
