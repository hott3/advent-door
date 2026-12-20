// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/advent_door_ui_state.dart';
import '../../theme/advent_theme.dart';
import '../atoms/ornament_bauble.dart';
import 'entry_dialog.dart';

/// Inline active-day inspector and registration card matching Stitch
/// `screen_light.html` (Borderless Tonal Elevation) & `screen_dark.html`
/// (Liquid Glass Refraction).
///
/// Stitch 対応:
/// - Active Day Inspector / Registration Card (`card-action`, `card-elevated`)
/// - Recessed borderless inputs (`input-field-icon`, `input-field-text`)
/// - Primary CTA (`button-primary`) / Dark Liquid Glass CTA
class DayInspectorCard extends StatefulWidget {
  const DayInspectorCard({
    super.key,
    required this.item,
    this.onSave,
    this.onEditTap,
    this.onOpenArticleTap,
  });

  final AdventDoorItem item;
  final EntrySaveCallback? onSave;
  final VoidCallback? onEditTap;
  final VoidCallback? onOpenArticleTap;

  @override
  State<DayInspectorCard> createState() => _DayInspectorCardState();
}

class _DayInspectorCardState extends State<DayInspectorCard> {
  late final TextEditingController _urlController;
  late final TextEditingController _titleController;
  late final TextEditingController _memoController;

  @override
  void initState() {
    super.initState();
    _urlController = TextEditingController(text: widget.item.url ?? '');
    _titleController = TextEditingController(text: widget.item.title ?? '');
    _memoController = TextEditingController(text: widget.item.memo ?? '');
  }

  @override
  void didUpdateWidget(covariant DayInspectorCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.item.dateKey != widget.item.dateKey) {
      _urlController.text = widget.item.url ?? '';
      _titleController.text = widget.item.title ?? '';
      _memoController.text = widget.item.memo ?? '';
    }
  }

  @override
  void dispose() {
    _urlController.dispose();
    _titleController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  void _handleSubmit() {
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
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    final dayNumber = widget.item.day.toString().padLeft(2, '0');

    return Container(
      padding: EdgeInsets.all(spacing.gutterLg),
      decoration: BoxDecoration(
        color: isDark
            ? cs.surfaceContainer.withValues(alpha: 0.72)
            : cs.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(radii.lg),
        border: isDark
            ? Border.all(
                color: Colors.white.withValues(alpha: 0.14),
                width: 1,
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.black : const Color(0xFF1C1C19))
                .withValues(alpha: isDark ? 0.35 : 0.06),
            blurRadius: isDark ? 24 : 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              OrnamentBauble(
                day: widget.item.day,
                status: widget.item.status,
                size: 44,
                showStatusBadge: false,
              ),
              SizedBox(width: spacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DAY $dayNumber',
                      style: theme.adventTypography.monoSm.copyWith(
                        color: isDark ? cs.tertiary : cs.secondary,
                      ),
                    ),
                    Text(
                      '12月${widget.item.day}日',
                      style: theme.textTheme.titleMedium,
                    ),
                  ],
                ),
              ),
              _StatusPill(status: widget.item.status),
            ],
          ),
          SizedBox(height: spacing.gutterMd),
          if (widget.item.status.isOpened)
            _buildSavedView(theme)
          else if (widget.item.status == AdventDoorStatus.todayUnopened)
            _buildRegistrationForm(theme, colors)
          else
            Text(
              widget.item.status == AdventDoorStatus.futureLocked
                  ? '12月${widget.item.day}日になると扉が開きます。当日をお楽しみに。'
                  : '12月${widget.item.day}日は未登録のまま過ぎました。',
              style: theme.textTheme.bodySmall,
            ),
        ],
      ),
    );
  }

  InputDecoration _recessedInputDecoration(
    ThemeData theme, {
    required String hintText,
    IconData? prefixIcon,
  }) {
    final cs = theme.colorScheme;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: isDark
          ? cs.surfaceContainerLowest.withValues(alpha: 0.65)
          : cs.surfaceContainerLow,
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, size: 18, color: cs.outline)
          : null,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radii.md),
        borderSide: isDark
            ? BorderSide(color: Colors.white.withValues(alpha: 0.08))
            : BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radii.md),
        borderSide: isDark
            ? BorderSide(color: Colors.white.withValues(alpha: 0.08))
            : BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radii.md),
        borderSide: BorderSide(
          color: isDark ? cs.tertiary : cs.primary,
          width: 1.5,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
    );
  }

  Widget _buildRegistrationForm(ThemeData theme, AdventColors colors) {
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          controller: _urlController,
          decoration: _recessedInputDecoration(
            theme,
            hintText: 'https://zenn.dev/...',
            prefixIcon: Icons.link_rounded,
          ),
        ),
        SizedBox(height: spacing.sm),
        TextField(
          controller: _titleController,
          decoration: _recessedInputDecoration(
            theme,
            hintText: '記事タイトル（任意）',
          ),
        ),
        SizedBox(height: spacing.sm),
        TextField(
          controller: _memoController,
          decoration: _recessedInputDecoration(
            theme,
            hintText: 'ひとこと感想メモ（任意）',
          ),
        ),
        SizedBox(height: spacing.gutterMd),
        if (isDark)
          OutlinedButton.icon(
            onPressed: _handleSubmit,
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white.withValues(alpha: 0.07),
              foregroundColor: cs.onSurface,
              side: BorderSide(
                color: colors.ornamentGold.withValues(alpha: 0.55),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(radii.md),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: spacing.gutterLg,
                vertical: spacing.gutterMd,
              ),
            ),
            icon: Icon(
              Icons.bookmark_add_outlined,
              size: 18,
              color: colors.ornamentGold,
            ),
            label: const Text('この日の記事を登録する'),
          )
        else
          FilledButton.icon(
            onPressed: _handleSubmit,
            icon: const Icon(Icons.bookmark_add_outlined, size: 18),
            label: const Text('この日の記事を登録する'),
          ),
      ],
    );
  }

  Widget _buildSavedView(ThemeData theme) {
    final cs = theme.colorScheme;
    final spacing = theme.adventSpacing;
    final title = (widget.item.title != null && widget.item.title!.isNotEmpty)
        ? widget.item.title!
        : (widget.item.url ?? 'お気に入り記事');

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: theme.textTheme.titleMedium,
        ),
        if (widget.item.url != null && widget.item.url!.isNotEmpty) ...[
          SizedBox(height: spacing.xs),
          Text(
            widget.item.url!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: cs.primary),
          ),
        ],
        if (widget.item.memo != null && widget.item.memo!.isNotEmpty) ...[
          SizedBox(height: spacing.xs),
          Text(
            widget.item.memo!,
            style: theme.textTheme.bodySmall,
          ),
        ],
        SizedBox(height: spacing.gutterMd),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (widget.onEditTap != null)
              OutlinedButton(
                onPressed: widget.onEditTap,
                child: const Text('内容を編集する'),
              ),
            if (widget.onEditTap != null && widget.onOpenArticleTap != null)
              SizedBox(width: spacing.sm),
            if (widget.onOpenArticleTap != null)
              FilledButton.icon(
                onPressed: widget.onOpenArticleTap,
                icon: const Icon(Icons.open_in_new_rounded, size: 16),
                label: const Text('記事を開く'),
              ),
          ],
        ),
      ],
    );
  }
}

class _StatusPill extends StatelessWidget {
  const _StatusPill({required this.status});

  final AdventDoorStatus status;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;
    final isDark = theme.brightness == Brightness.dark;

    final (String label, Color bg, Color fg, IconData? icon, Color? iconColor) =
        switch (status) {
      AdventDoorStatus.todayUnopened => isDark
          ? (
              '今日',
              Colors.white.withValues(alpha: 0.08),
              const Color(0xFFFFEDD5),
              Icons.card_giftcard_rounded,
              colors.ornamentGold,
            )
          : (
              '今日',
              cs.secondaryContainer,
              cs.onSecondaryContainer,
              Icons.card_giftcard_rounded,
              cs.onSecondaryContainer,
            ),
      AdventDoorStatus.todayRegistered || AdventDoorStatus.pastRegistered => (
          '登録済み',
          colors.successContainer,
          colors.onSuccessContainer,
          Icons.check_circle_rounded,
          colors.onSuccessContainer,
        ),
      AdventDoorStatus.pastEmpty => (
          '未登録',
          cs.surfaceContainerHigh,
          cs.onSurfaceVariant,
          null,
          null,
        ),
      AdventDoorStatus.futureLocked => (
          '公開前',
          cs.surfaceContainerHigh,
          cs.outline,
          Icons.lock_outline_rounded,
          cs.outline,
        ),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radii.full),
        border: isDark && status == AdventDoorStatus.todayUnopened
            ? Border.all(color: Colors.white.withValues(alpha: 0.14))
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: iconColor ?? fg),
            SizedBox(width: spacing.xs),
          ],
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: fg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
