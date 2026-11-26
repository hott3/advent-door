import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `02_Components/Atoms` catalog folder.
WidgetbookFolder buildAtomsFolder() {
  return WidgetbookFolder(
    name: 'Atoms',
    children: [
      WidgetbookComponent(
        name: 'DayBadge',
        useCases: [
          WidgetbookUseCase(
            name: 'day-badge-interactive',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'day',
                initialValue: 12,
                min: 1,
                max: 25,
              );
              final isToday = context.knobs.boolean(
                label: 'isToday',
                initialValue: true,
              );
              final isLocked = context.knobs.boolean(
                label: 'isLocked',
                initialValue: false,
              );

              return Center(
                child: DayBadge(
                  day: day,
                  isToday: isToday,
                  isLocked: isLocked,
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'OrnamentIcon',
        useCases: [
          WidgetbookUseCase(
            name: 'ornament-icon-all_states',
            builder: (context) {
              final size = context.knobs.double.slider(
                label: 'size',
                initialValue: 28,
                min: 16,
                max: 56,
              );
              final spacing = Theme.of(context).adventSpacing;
              final colors = Theme.of(context).adventColors;

              return Center(
                child: Wrap(
                  spacing: spacing.lg,
                  runSpacing: spacing.md,
                  children: [
                    for (final status in AdventDoorStatus.values)
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          OrnamentIcon(status: status, size: size),
                          SizedBox(height: spacing.xs),
                          Text(
                            status.name,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: colors.textMuted),
                          ),
                        ],
                      ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      WidgetbookComponent(
        name: 'DoorFrame',
        useCases: [
          WidgetbookUseCase(
            name: 'door-frame-interactive',
            builder: (context) {
              final isOpen = context.knobs.boolean(
                label: 'isOpen',
                initialValue: false,
              );
              final isToday = context.knobs.boolean(
                label: 'isToday',
                initialValue: true,
              );
              final isLocked = context.knobs.boolean(
                label: 'isLocked',
                initialValue: false,
              );

              return Center(
                child: SizedBox(
                  width: 140,
                  height: 140,
                  child: DoorFrame(
                    isOpen: isOpen,
                    isToday: isToday,
                    isLocked: isLocked,
                    onTap: () {},
                    child: Center(
                      child: Text(
                        isOpen ? 'OPEN' : 'CLOSED',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: Theme.of(context).adventColors.textPrimary,
                            ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    ],
  );
}
