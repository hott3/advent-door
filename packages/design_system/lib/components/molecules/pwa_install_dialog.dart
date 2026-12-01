// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../theme/advent_theme.dart';

/// Display mode for [PwaInstallDialog].
enum PwaInstallGuideMode {
  /// Browser supports native `beforeinstallprompt` installation.
  nativePrompt,

  /// iOS Safari requires manual "Add to Home Screen" steps.
  iosSafariGuide,
}

/// Modal dialog guiding the user to install the app to their home screen.
class PwaInstallDialog extends StatelessWidget {
  const PwaInstallDialog({
    super.key,
    required this.mode,
    this.onInstall,
    this.onClose,
  });

  final PwaInstallGuideMode mode;
  final VoidCallback? onInstall;
  final VoidCallback? onClose;

  void _handleClose(BuildContext context) {
    if (onClose != null) {
      onClose!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.adventColors;
    final spacing = theme.adventSpacing;
    final radii = theme.adventRadii;

    return Dialog(
      backgroundColor: colors.doorClosedSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radii.card),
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
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: colors.ornamentGlow,
                      size: 24,
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => _handleClose(context),
                      tooltip: '閉じる',
                      icon: Icon(Icons.close_rounded, color: colors.textMuted),
                    ),
                  ],
                ),
                SizedBox(height: spacing.sm),
                Text(
                  'ホーム画面に追加しませんか？',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: spacing.xs),
                Text(
                  'ホーム画面に追加すると、明日の扉もすぐに開けます。',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.textMuted,
                  ),
                ),
                SizedBox(height: spacing.md),
                switch (mode) {
                  PwaInstallGuideMode.nativePrompt =>
                    _buildNativePromptActions(context, spacing),
                  PwaInstallGuideMode.iosSafariGuide =>
                    _buildIosSafariGuide(context, theme, colors, spacing, radii),
                },
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNativePromptActions(
    BuildContext context,
    AdventSpacing spacing,
  ) {
    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      alignment: WrapAlignment.end,
      children: [
        TextButton(
          onPressed: () => _handleClose(context),
          child: const Text('あとで'),
        ),
        FilledButton.icon(
          onPressed: onInstall,
          icon: const Icon(Icons.add_to_home_screen_rounded),
          label: const Text('ホーム画面に追加'),
        ),
      ],
    );
  }

  Widget _buildIosSafariGuide(
    BuildContext context,
    ThemeData theme,
    AdventColors colors,
    AdventSpacing spacing,
    AdventRadii radii,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: EdgeInsets.all(spacing.md),
          decoration: BoxDecoration(
            color: colors.doorLockedSurface,
            borderRadius: BorderRadius.circular(radii.door),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IosStepRow(
                icon: Icons.ios_share_rounded,
                text: '1. 画面下部の共有アイコンをタップ',
                colors: colors,
                spacing: spacing,
                textStyle: theme.textTheme.bodyMedium,
              ),
              SizedBox(height: spacing.sm),
              _IosStepRow(
                icon: Icons.add_box_outlined,
                text: '2. 「ホーム画面に追加」を選択',
                colors: colors,
                spacing: spacing,
                textStyle: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        SizedBox(height: spacing.sm),
        Text(
          '※ Safari でホーム画面に追加した場合、これまで Safari で登録したデータは引き継がれません。',
          style: theme.textTheme.labelSmall?.copyWith(
            color: colors.textMuted,
          ),
        ),
        SizedBox(height: spacing.md),
        Align(
          alignment: Alignment.centerRight,
          child: OutlinedButton(
            onPressed: () => _handleClose(context),
            child: const Text('閉じる'),
          ),
        ),
      ],
    );
  }
}

class _IosStepRow extends StatelessWidget {
  const _IosStepRow({
    required this.icon,
    required this.text,
    required this.colors,
    required this.spacing,
    required this.textStyle,
  });

  final IconData icon;
  final String text;
  final AdventColors colors;
  final AdventSpacing spacing;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 20, color: colors.ornamentGlow),
        SizedBox(width: spacing.sm),
        Expanded(
          child: Text(
            text,
            style: textStyle?.copyWith(color: colors.textPrimary),
          ),
        ),
      ],
    );
  }
}
