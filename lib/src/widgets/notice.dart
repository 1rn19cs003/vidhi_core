import 'package:flutter/material.dart';

import '../theme/vidhi_theme.dart';

/// What a message is about; each kind has its own light colour and icon.
enum VidhiNoticeKind {
  success(
    VidhiColors.successBg,
    VidhiColors.successDark,
    Icons.check_circle_outline,
  ),
  pending(VidhiColors.warningBg, VidhiColors.warningDark, Icons.schedule),
  error(VidhiColors.errorBg, VidhiColors.errorDark, Icons.error_outline),
  info(VidhiColors.infoBg, VidhiColors.infoDark, Icons.info_outline);

  final Color background;
  final Color foreground;
  final IconData icon;

  const VidhiNoticeKind(this.background, this.foreground, this.icon);
}

/// A light coloured box for a message that stays on the page.
class VidhiNotice extends StatelessWidget {
  final VidhiNoticeKind kind;
  final String text;

  /// A second, smaller line.
  final String? detail;

  /// Buttons under the text, such as Retry or Cancel.
  final List<Widget> actions;

  /// Shown between the text and the buttons, such as a progress bar.
  final Widget? child;

  const VidhiNotice({
    super.key,
    required this.kind,
    required this.text,
    this.detail,
    this.actions = const [],
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    final color = kind.foreground;
    return Semantics(
      liveRegion: true,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: kind.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(kind.icon, size: 20, color: color),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: TextStyle(color: color, fontWeight: FontWeight.w600),
                  ),
                  if (detail != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        detail!,
                        style: TextStyle(color: color, fontSize: 13),
                      ),
                    ),
                  if (child != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: child,
                    ),
                  if (actions.isNotEmpty)
                    TextButtonTheme(
                      data: TextButtonThemeData(
                        style: TextButton.styleFrom(foregroundColor: color),
                      ),
                      child: Wrap(spacing: 8, children: actions),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A small coloured label, such as "Waiting for approval".
class VidhiStatusChip extends StatelessWidget {
  final VidhiNoticeKind kind;
  final String label;

  const VidhiStatusChip({super.key, required this.kind, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: kind.background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text.rich(
        TextSpan(
          children: [
            WidgetSpan(
              alignment: PlaceholderAlignment.middle,
              child: Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Icon(kind.icon, size: 14, color: kind.foreground),
              ),
            ),
            TextSpan(text: label),
          ],
        ),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: kind.foreground,
        ),
      ),
    );
  }
}

/// A short message at the bottom of the screen. Errors are red, anything else is
/// green unless [kind] says otherwise.
void showVidhiMessage(
  BuildContext context,
  Object message, {
  VidhiNoticeKind? kind,
}) {
  final look =
      kind ??
      (message is Exception || message is Error
          ? VidhiNoticeKind.error
          : VidhiNoticeKind.success);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: look.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: look.foreground.withValues(alpha: 0.25)),
        ),
        content: Row(
          children: [
            Icon(look.icon, size: 20, color: look.foreground),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '$message',
                style: TextStyle(
                  color: look.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}
