import 'package:design_system/design_system.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// Builds the `03_Components/Atoms` catalog folder.
///
/// Stitch デザインとの対応表（P2）:
/// - `DayBadge` ↔ Stitch `Badge` (`badge-numeric`, `badge-warning`) + `mono-lg`
/// - `OrnamentIcon` ↔ Stitch `components_ornaments.html` の状態アイコン群
/// - `DoorFrame` ↔ Stitch オーナメントセル容器（Tonal Elevation / Liquid Glass）
WidgetbookFolder buildAtomsFolder() {
  return WidgetbookFolder(
    name: 'Atoms',
    children: [
      WidgetbookComponent(
        name: 'OrnamentBauble',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive / 32種）',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: 'オーナメント番号（day: 1〜32）',
                initialValue: 1,
                min: 1,
                max: 32,
              );
              final status = context.knobs.object.dropdown<AdventDoorStatus>(
                label: '扉の状態（status）',
                options: AdventDoorStatus.values,
                labelBuilder: (value) => value.name,
              );
              final size = context.knobs.double.slider(
                label: 'オーナメントサイズ（size）',
                initialValue: 76,
                min: 40,
                max: 120,
              );
              final showStatusBadge = context.knobs.boolean(
                label: '右下バッジ表示（showStatusBadge）',
                initialValue: true,
              );
              final preset = OrnamentBauble.presetForDay(day);
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    OrnamentBauble(
                      day: day,
                      status: status,
                      size: size,
                      showStatusBadge: showStatusBadge,
                    ),
                    SizedBox(height: Theme.of(context).adventSpacing.sm),
                    Text(
                      '${day.toString().padLeft(2, '0')} ${preset.name} (${preset.shape})',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ],
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（全32パターン）',
            builder: (context) {
              final isUnused = context.knobs.boolean(
                label: '未使用シルエット表示（isUnused）',
                initialValue: false,
              );
              final spacing = Theme.of(context).adventSpacing;
              final status = isUnused
                  ? AdventDoorStatus.futureLocked
                  : AdventDoorStatus.pastRegistered;

              return SingleChildScrollView(
                padding: EdgeInsets.all(spacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Stitch 32パターン オーナメント一覧（${isUnused ? "未使用シルエット" : "使用中カラー"}）',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    SizedBox(height: spacing.md),
                    Wrap(
                      spacing: spacing.md,
                      runSpacing: spacing.lg,
                      children: [
                        for (final preset in kStitchOrnamentPresets)
                          SizedBox(
                            width: 112,
                            child: _LabeledSample(
                              label:
                                  '${preset.index.toString().padLeft(2, '0')} ${preset.name}',
                              child: OrnamentBauble(
                                day: preset.index,
                                status: status,
                                size: 68,
                              ),
                            ),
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
        name: 'DayBadge',
        useCases: [
          WidgetbookUseCase(
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final day = context.knobs.int.slider(
                label: '日付（day）',
                initialValue: 5,
                min: 1,
                max: 25,
              );
              final isToday = context.knobs.boolean(
                label: '当日強調（isToday）',
                initialValue: true,
              );
              final isLocked = context.knobs.boolean(
                label: 'ロック状態（isLocked）',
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
          WidgetbookUseCase(
            name: '② 見え方の一覧（all-variants）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return Center(
                child: Wrap(
                  spacing: spacing.lg,
                  runSpacing: spacing.md,
                  children: [
                    const _LabeledSample(
                      label: '通常日（既定）',
                      child: DayBadge(day: 3),
                    ),
                    const _LabeledSample(
                      label: '当日（isToday: true）',
                      child: DayBadge(day: 5, isToday: true),
                    ),
                    const _LabeledSample(
                      label: 'ロック（isLocked: true）',
                      child: DayBadge(day: 24, isLocked: true),
                    ),
                  ],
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
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final status = context.knobs.object.dropdown<AdventDoorStatus>(
                label: '扉の状態（status）',
                options: AdventDoorStatus.values,
                labelBuilder: (value) => value.name,
              );
              final size = context.knobs.double.slider(
                label: 'アイコンサイズ（size）',
                initialValue: 28,
                min: 16,
                max: 56,
              );
              return Center(
                child: OrnamentIcon(status: status, size: size),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（all-states）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return Center(
                child: Wrap(
                  spacing: spacing.lg,
                  runSpacing: spacing.md,
                  children: [
                    for (final status in AdventDoorStatus.values)
                      _LabeledSample(
                        label: status.name,
                        child: OrnamentIcon(status: status),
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
            name: '① 操作できる使用例（interactive）',
            builder: (context) {
              final isOpen = context.knobs.boolean(
                label: '開封済み（isOpen）',
                initialValue: false,
              );
              final isToday = context.knobs.boolean(
                label: '当日強調（isToday）',
                initialValue: true,
              );
              final isLocked = context.knobs.boolean(
                label: 'ロック状態（isLocked）',
                initialValue: false,
              );
              final isSelected = context.knobs.boolean(
                label: '選択状態（isSelected）',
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
                    isSelected: isSelected,
                    onTap: () {},
                    child: Center(
                      child: Text(
                        isOpen ? 'OPEN' : 'CLOSED',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: isOpen
                                  ? Theme.of(context).colorScheme.onPrimary
                                  : Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          WidgetbookUseCase(
            name: '② 見え方の一覧（all-states）',
            builder: (context) {
              final spacing = Theme.of(context).adventSpacing;
              return Center(
                child: Wrap(
                  spacing: spacing.md,
                  runSpacing: spacing.md,
                  children: [
                    _FrameSample(
                      label: '当日・未開封',
                      frame: DoorFrame(
                        isOpen: false,
                        isToday: true,
                        isLocked: false,
                        onTap: () {},
                        child: const Center(child: Text('TODAY')),
                      ),
                    ),
                    _FrameSample(
                      label: '開封済み',
                      frame: DoorFrame(
                        isOpen: true,
                        isToday: false,
                        isLocked: false,
                        onTap: () {},
                        child: const Center(child: Text('OPEN')),
                      ),
                    ),
                    _FrameSample(
                      label: '選択中',
                      frame: DoorFrame(
                        isOpen: false,
                        isToday: true,
                        isLocked: false,
                        isSelected: true,
                        onTap: () {},
                        child: const Center(child: Text('SELECTED')),
                      ),
                    ),
                    const _FrameSample(
                      label: '未来・ロック',
                      frame: DoorFrame(
                        isOpen: false,
                        isToday: false,
                        isLocked: true,
                        child: Center(child: Text('LOCKED')),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    ],
  );
}

class _LabeledSample extends StatelessWidget {
  const _LabeledSample({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = Theme.of(context).adventSpacing;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        child,
        SizedBox(height: spacing.xs),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}

class _FrameSample extends StatelessWidget {
  const _FrameSample({required this.label, required this.frame});

  final String label;
  final Widget frame;

  @override
  Widget build(BuildContext context) {
    return _LabeledSample(
      label: label,
      child: SizedBox(width: 112, height: 112, child: frame),
    );
  }
}
