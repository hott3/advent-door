// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../components/molecules/advent_door_cell.dart';
import '../models/advent_door_ui_state.dart';
import '../theme/advent_theme.dart';

/// Pure UI view rendering the 25-day responsive advent calendar grid, progress
/// header, and share action.
class AdventCalendarView extends StatelessWidget {
  const AdventCalendarView({
    super.key,
    required this.items,
    required this.openedCount,
    this.totalCount = 25,
    this.onDoorTap,
    this.onShareTap,
    this.headerTrailing,
  });

  final List<AdventDoorItem> items;
  final int openedCount;
  final int totalCount;
  final ValueChanged<AdventDoorItem>? onDoorTap;
  final VoidCallback? onShareTap;
  final Widget? headerTrailing;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final progress =
        totalCount > 0 ? (openedCount / totalCount).clamp(0.0, 1.0) : 0.0;

    return Scaffold(
      backgroundColor: colors.canvasBackground,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 800
                ? 5
                : (constraints.maxWidth >= 520 ? 4 : 3);
            final childAspectRatio = constraints.maxWidth >= 800 ? 1.15 : 0.95;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 960),
                child: Padding(
                  padding: EdgeInsets.all(spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Advent Door',
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    color: colors.textPrimary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                SizedBox(height: spacing.xs),
                                Text(
                                  '$openedCount / $totalCount 日オープン',
                                  style: theme.textTheme.labelLarge?.copyWith(
                                    color: colors.ornamentGlow,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (headerTrailing != null) ...[
                            headerTrailing!,
                            SizedBox(width: spacing.sm),
                          ],
                          FilledButton.icon(
                            onPressed: onShareTap,
                            icon: const Icon(Icons.ios_share_rounded, size: 18),
                            label: const Text('シェア'),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing.sm),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(radii.badge),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: colors.doorClosedSurface,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colors.ornamentGlow,
                          ),
                        ),
                      ),
                      SizedBox(height: spacing.md),
                      Expanded(
                        child: GridView.builder(
                          itemCount: items.length,
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: crossAxisCount,
                            crossAxisSpacing: spacing.sm,
                            mainAxisSpacing: spacing.sm,
                            childAspectRatio: childAspectRatio,
                          ),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return AdventDoorCell(
                              item: item,
                              onTap: onDoorTap != null
                                  ? () => onDoorTap!(item)
                                  : null,
                            );
                          },
                        ),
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
