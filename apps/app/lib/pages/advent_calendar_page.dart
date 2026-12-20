import 'dart:async';

import 'package:advent_door/models/advent_day_status.dart';
import 'package:advent_door/services/pwa_install_service.dart';
import 'package:advent_door/view_models/advent_calendar_view_model.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

/// Production page binding [AdventCalendarViewModel] to [AdventCalendarView]
/// (Stitch 1:1 ornament grid + inline [DayInspectorCard]), modal dialogs/sheets,
/// Light/Dark toggle, and a debug-only date slider.
class AdventCalendarPage extends StatefulWidget {
  const AdventCalendarPage({
    super.key,
    required this.viewModel,
    this.onLaunchUri,
    this.isDarkMode = false,
    this.onToggleTheme,
  });

  final AdventCalendarViewModel viewModel;
  final Future<bool> Function(Uri uri)? onLaunchUri;
  final bool isDarkMode;
  final VoidCallback? onToggleTheme;

  @override
  State<AdventCalendarPage> createState() => _AdventCalendarPageState();
}

class _AdventCalendarPageState extends State<AdventCalendarPage> {
  int? _selectedDay;

  AdventCalendarViewModel get viewModel => widget.viewModel;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final items = viewModel.days.map(_toUiItem).toList(growable: false);
        final activeDay = (_selectedDay ?? viewModel.effectiveDate.day)
            .clamp(1, items.length);
        final selectedItem = items[activeDay - 1];

        return Column(
          children: [
            if (kDebugMode)
              _DebugClockBar(
                viewModel: viewModel,
                onDateChanged: (day) => setState(() => _selectedDay = day),
              ),
            Expanded(
              child: AdventCalendarView(
                items: items,
                openedCount: viewModel.completedCount,
                totalCount: AdventCalendarViewModel.totalDays,
                selectedItem: selectedItem,
                onDoorTap: (item) => setState(() => _selectedDay = item.day),
                onShareTap: () => unawaited(_openShareSheet(context)),
                onSaveSelected: (url, {title, memo}) => unawaited(
                  _handleInlineSaveEntry(
                    pageContext: context,
                    day: selectedItem.day,
                    url: url,
                    title: title,
                    memo: memo,
                  ),
                ),
                onEditSelected: () =>
                    unawaited(_openEntryDialog(context, selectedItem)),
                onOpenSelected: selectedItem.url != null
                    ? () => unawaited(_launchArticleUrl(selectedItem.url!))
                    : null,
                headerTrailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.onToggleTheme != null)
                      IconButton(
                        onPressed: widget.onToggleTheme,
                        tooltip: widget.isDarkMode
                            ? 'ライトテーマへ切替'
                            : 'ダークテーマへ切替',
                        icon: Icon(
                          widget.isDarkMode
                              ? Icons.light_mode_rounded
                              : Icons.dark_mode_rounded,
                          size: 20,
                        ),
                      ),
                    if (viewModel.canShowPwaInstall)
                      IconButton(
                        onPressed: () =>
                            unawaited(_openPwaInstallDialog(context)),
                        icon: const Icon(
                          Icons.add_to_home_screen_rounded,
                          size: 20,
                        ),
                        tooltip: 'ホーム画面に追加',
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  AdventDoorItem _toUiItem(AdventDayCellState cell) {
    return AdventDoorItem(
      day: cell.day,
      dateKey: cell.dateKey,
      status: _toUiStatus(cell.status),
      url: cell.entry?.url,
      title: cell.entry?.title,
      memo: cell.entry?.memo,
    );
  }

  AdventDoorStatus _toUiStatus(AdventDayStatus status) {
    return switch (status) {
      AdventDayStatus.todayUnopened => AdventDoorStatus.todayUnopened,
      AdventDayStatus.todayRegistered => AdventDoorStatus.todayRegistered,
      AdventDayStatus.pastEmpty => AdventDoorStatus.pastEmpty,
      AdventDayStatus.pastRegistered => AdventDoorStatus.pastRegistered,
      AdventDayStatus.futureLocked => AdventDoorStatus.futureLocked,
    };
  }

  Future<void> _handleInlineSaveEntry({
    required BuildContext pageContext,
    required int day,
    required String url,
    String? title,
    String? memo,
  }) async {
    final saved = await viewModel.saveEntry(
      day: day,
      url: url,
      title: title,
      memo: memo,
    );
    if (saved && viewModel.pendingAutoPwaPrompt && pageContext.mounted) {
      await viewModel.consumeAutoPwaPrompt();
      if (pageContext.mounted) {
        await _openPwaInstallDialog(pageContext);
      }
    }
  }

  Future<void> _openEntryDialog(
    BuildContext context,
    AdventDoorItem item,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return EntryDialog(
          item: item,
          onSave: (url, {title, memo}) => unawaited(
            _handleSaveEntry(
              pageContext: context,
              dialogContext: dialogContext,
              day: item.day,
              url: url,
              title: title,
              memo: memo,
            ),
          ),
          onDelete: item.status.isOpened
              ? () => unawaited(_handleDeleteEntry(dialogContext, item.day))
              : null,
          onShareToX: item.status.isOpened
              ? () => unawaited(_launchShareToX(item.day))
              : null,
        );
      },
    );
  }

  Future<void> _handleSaveEntry({
    required BuildContext pageContext,
    required BuildContext dialogContext,
    required int day,
    required String url,
    String? title,
    String? memo,
  }) async {
    final saved = await viewModel.saveEntry(
      day: day,
      url: url,
      title: title,
      memo: memo,
    );
    if (saved && dialogContext.mounted) {
      Navigator.of(dialogContext).pop();
    }
    if (saved && viewModel.pendingAutoPwaPrompt && pageContext.mounted) {
      await viewModel.consumeAutoPwaPrompt();
      if (pageContext.mounted) {
        await _openPwaInstallDialog(pageContext);
      }
    }
  }

  Future<void> _openPwaInstallDialog(BuildContext context) async {
    final guideMode = switch (viewModel.pwaInstallMode) {
      PwaInstallMode.nativePrompt => PwaInstallGuideMode.nativePrompt,
      PwaInstallMode.iosSafari => PwaInstallGuideMode.iosSafariGuide,
      PwaInstallMode.unsupported => null,
    };
    if (guideMode == null) {
      return;
    }

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return PwaInstallDialog(
          mode: guideMode,
          onInstall: guideMode == PwaInstallGuideMode.nativePrompt
              ? () => unawaited(_handlePwaInstall(dialogContext))
              : null,
          onClose: () {
            if (dialogContext.mounted) {
              Navigator.of(dialogContext).pop();
            }
          },
        );
      },
    );
  }

  Future<void> _handlePwaInstall(BuildContext dialogContext) async {
    await viewModel.requestPwaInstall();
    if (dialogContext.mounted) {
      Navigator.of(dialogContext).pop();
    }
  }

  Future<void> _handleDeleteEntry(
    BuildContext dialogContext,
    int day,
  ) async {
    final deleted = await viewModel.deleteEntry(day);
    if (deleted && dialogContext.mounted) {
      Navigator.of(dialogContext).pop();
    }
  }

  Future<void> _openShareSheet(BuildContext context) async {
    final todayDay = viewModel.effectiveDate.day;
    final canShareTodayToX = viewModel.buildShareTweetUri(todayDay) != null;

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return ShareSheet(
          openedCount: viewModel.completedCount,
          totalCount: AdventCalendarViewModel.totalDays,
          canShareTodayToX: canShareTodayToX,
          onCopyMarkdown: () => unawaited(
            _handleCopyMarkdown(
              pageContext: context,
              sheetContext: sheetContext,
            ),
          ),
          onShareTodayToX: () => unawaited(
            _handleShareTodayToX(
              sheetContext: sheetContext,
              todayDay: todayDay,
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleCopyMarkdown({
    required BuildContext pageContext,
    required BuildContext sheetContext,
  }) async {
    final markdown = viewModel.exportMarkdown();
    await Clipboard.setData(ClipboardData(text: markdown));

    if (sheetContext.mounted) {
      Navigator.of(sheetContext).pop();
    }
    if (pageContext.mounted) {
      ScaffoldMessenger.of(pageContext)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          const SnackBar(
            content: Text('Markdownをクリップボードにコピーしました'),
          ),
        );
    }
  }

  Future<void> _handleShareTodayToX({
    required BuildContext sheetContext,
    required int todayDay,
  }) async {
    if (sheetContext.mounted) {
      Navigator.of(sheetContext).pop();
    }
    await _launchShareToX(todayDay);
  }

  Future<void> _launchShareToX(int day) async {
    final uri = viewModel.buildShareTweetUri(day);
    if (uri == null) {
      return;
    }
    await _launchUri(uri);
  }

  Future<void> _launchArticleUrl(String rawUrl) async {
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null || !uri.hasScheme) {
      return;
    }
    await _launchUri(uri);
  }

  Future<void> _launchUri(Uri uri) async {
    final launcher = widget.onLaunchUri;
    if (launcher != null) {
      await launcher(uri);
      return;
    }
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }
}

class _DebugClockBar extends StatelessWidget {
  const _DebugClockBar({
    required this.viewModel,
    required this.onDateChanged,
  });

  final AdventCalendarViewModel viewModel;
  final ValueChanged<int> onDateChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final effectiveDate = viewModel.effectiveDate;
    final isOverridden = viewModel.debugDate != null;

    return Material(
      color: cs.surfaceContainer,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.xs,
          ),
          child: Row(
            children: [
              Text(
                'DEBUG 12/${effectiveDate.day}',
                style: theme.adventTypography.monoSm.copyWith(
                  color: cs.primary,
                ),
              ),
              Expanded(
                child: Slider(
                  value: effectiveDate.day.toDouble(),
                  min: 1,
                  max: AdventCalendarViewModel.totalDays.toDouble(),
                  divisions: AdventCalendarViewModel.totalDays - 1,
                  label: '12/${effectiveDate.day}',
                  onChanged: (value) {
                    final day = value.round();
                    viewModel.setDebugDate(
                      DateTime(
                        effectiveDate.year,
                        DateTime.december,
                        day,
                      ),
                    );
                    onDateChanged(day);
                  },
                ),
              ),
              TextButton(
                onPressed: isOverridden
                    ? () {
                        viewModel.clearDebugDate();
                        onDateChanged(viewModel.effectiveDate.day);
                      }
                    : null,
                child: const Text('リセット'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
