// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';
import '../atoms/day_badge.dart';
import '../atoms/ornament_icon.dart';

/// Callback invoked when saving an entry from [EntryDialog].
typedef EntrySaveCallback = void Function(
  String url, {
  String? title,
  String? memo,
});

/// Modal dialog for viewing, quick-pasting, editing, or deleting a door entry.
///
/// Stitch 対応: `Card` (`card-action`) + `Input Field` (`input-field-icon` /
/// `input-field-text`) + `Button` (`button-primary` / `button-secondary`)
class EntryDialog extends StatefulWidget {
  const EntryDialog({
    super.key,
    required this.item,
    this.onSave,
    this.onDelete,
    this.onShareToX,
    this.onClose,
  });

  final AdventDoorItem item;
  final EntrySaveCallback? onSave;
  final VoidCallback? onDelete;
  final VoidCallback? onShareToX;
  final VoidCallback? onClose;

  @override
  State<EntryDialog> createState() => _EntryDialogState();
}

class _EntryDialogState extends State<EntryDialog> {
  late final TextEditingController _urlController;
  late final TextEditingController _titleController;
  late final TextEditingController _memoController;
  bool _hasAutoSaved = false;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(text: widget.item.url ?? '');
    _titleController = TextEditingController(text: widget.item.title ?? '');
    _memoController = TextEditingController(text: widget.item.memo ?? '');
  }

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  void _handleClose() {
    if (widget.onClose != null) {
      widget.onClose!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  void _handleQuickPasteChanged(String value) {
    if (_hasAutoSaved) {
      return;
    }
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return;
    }
    _hasAutoSaved = true;
    widget.onSave?.call(trimmed);
  }

  void _handleEditSave() {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      return;
    }
    final title = _titleController.text.trim();
    final memo = _memoController.text.trim();
    widget.onSave?.call(
      url,
      title: title.isEmpty ? null : title,
      memo: memo.isEmpty ? null : memo,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    return Dialog(
      backgroundColor:
          isDark ? cs.surfaceContainer : cs.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radii.md),
        side: BorderSide(color: cs.outlineVariant),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: EdgeInsets.all(spacing.lg),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    DayBadge(
                      day: widget.item.day,
                      isToday: widget.item.status.isToday,
                      isLocked: widget.item.status.isLocked,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: _handleClose,
                      tooltip: '閉じる',
                      icon: Icon(
                        Icons.close_rounded,
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: spacing.gutterMd),
                switch (widget.item.status) {
                  AdventDoorStatus.todayUnopened => _buildTodayEmpty(theme),
                  AdventDoorStatus.todayRegistered ||
                  AdventDoorStatus.pastRegistered =>
                    _buildRegisteredEditor(theme),
                  AdventDoorStatus.pastEmpty ||
                  AdventDoorStatus.futureLocked =>
                    _buildReadOnlyNotice(theme),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTodayEmpty(ThemeData theme) {
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '12月${widget.item.day}日の記事をしまう',
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: spacing.xs),
        Text(
          'URL やテキストをペーストすると、完了ボタンなしで即保存されます。',
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: spacing.md),
        TextField(
          controller: _urlController,
          autofocus: true,
          onChanged: _handleQuickPasteChanged,
          decoration: InputDecoration(
            labelText: 'お気に入り記事のURL',
            hintText: 'https://zenn.dev/...',
            prefixIcon: Icon(Icons.link_rounded, color: cs.outline),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisteredEditor(ThemeData theme) {
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '12月${widget.item.day}日の記録',
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: spacing.md),
        TextField(
          controller: _urlController,
          decoration: InputDecoration(
            labelText: 'お気に入り記事のURL',
            prefixIcon: Icon(Icons.link_rounded, color: cs.outline),
          ),
        ),
        SizedBox(height: spacing.gutterMd),
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(
            labelText: 'タイトル（任意）',
          ),
        ),
        SizedBox(height: spacing.gutterMd),
        TextField(
          controller: _memoController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'ひとこと感想メモ（任意）',
          ),
        ),
        SizedBox(height: spacing.md),
        Divider(color: cs.outlineVariant.withValues(alpha: 0.6), height: 1),
        SizedBox(height: spacing.gutterMd),
        Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          alignment: WrapAlignment.end,
          children: [
            if (widget.onDelete != null)
              TextButton.icon(
                onPressed: widget.onDelete,
                style: TextButton.styleFrom(foregroundColor: cs.error),
                icon: const Icon(Icons.delete_outline_rounded, size: 18),
                label: const Text('削除'),
              ),
            if (widget.onShareToX != null)
              OutlinedButton.icon(
                onPressed: widget.onShareToX,
                icon: const Icon(Icons.share_rounded, size: 18),
                label: const Text('Xでシェア'),
              ),
            FilledButton(
              onPressed: _handleEditSave,
              child: const Text('保存'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildReadOnlyNotice(ThemeData theme) {
    final spacing = theme.adventSpacing;
    final isFuture = widget.item.status == AdventDoorStatus.futureLocked;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        OrnamentIcon(status: widget.item.status, size: 36),
        SizedBox(height: spacing.md),
        Text(
          isFuture
              ? '12月${widget.item.day}日の扉はまだ閉じられています'
              : '12月${widget.item.day}日は未開放のまま過ぎました',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium,
        ),
        SizedBox(height: spacing.xs),
        Text(
          isFuture
              ? '当日になるのをお楽しみに。'
              : 'その日だけの読書体験を大切にするため、後から埋め戻すことはできません。',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        SizedBox(height: spacing.md),
        OutlinedButton(
          onPressed: _handleClose,
          child: const Text('閉じる'),
        ),
      ],
    );
  }
}
