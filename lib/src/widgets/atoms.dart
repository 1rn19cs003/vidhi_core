import 'package:flutter/material.dart';

import '../api/vidhi_api_client.dart';
import '../theme/vidhi_theme.dart';
import 'pandit_avatar.dart';
import 'verified_tick.dart';

class VidhiButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final bool large;
  final Color? color;
  final IconData? icon;

  const VidhiButton({
    super.key,
    required this.label,
    this.onPressed,
    this.loading = false,
    this.large = false,
    this.color,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final minHeight = large ? 56.0 : 48.0;
    return SizedBox(
      width: double.infinity,
      height: minHeight,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: color ?? VidhiColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        onPressed: loading ? null : onPressed,
        child: loading
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: large ? 22 : 18),
                    const SizedBox(width: 8),
                  ],
                  // Hindi and Kannada labels can be long: shrink rather than cut off.
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        label,
                        style: TextStyle(
                          fontSize: large ? 17 : 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class VidhiCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color? color;

  const VidhiCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      decoration: BoxDecoration(
        color: color ?? VidhiColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VidhiColors.divider),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: padding,
      // Rows and checkboxes inside the card need this to show their tap ripple.
      child: Material(type: MaterialType.transparency, child: child),
    );
    if (onTap == null) return card;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: card,
    );
  }
}

class VidhiBadge extends StatelessWidget {
  final String label;
  final Color bgColor;
  final Color textColor;

  const VidhiBadge({
    super.key,
    required this.label,
    this.bgColor = VidhiColors.primaryBg,
    this.textColor = VidhiColors.primaryDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

class VidhiAvatarButton extends StatelessWidget {
  final String name;
  final VoidCallback onTap;

  /// Fetches the photo; without it the initials are shown.
  final VidhiApiClient? api;

  /// Path of the person's photo, or null when there is none.
  final String? photoUrl;

  /// Shows the green tick on the edge of the circle.
  final bool verified;

  const VidhiAvatarButton({
    super.key,
    required this.name,
    required this.onTap,
    this.api,
    this.photoUrl,
    this.verified = false,
  });

  String? _initials() {
    final trimmed = name.trim();
    if (trimmed.isEmpty ||
        trimmed.startsWith('+') ||
        RegExp(r'^\d+$').hasMatch(trimmed)) {
      return null;
    }
    final parts = trimmed
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return null;
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final initials = _initials();
    final circle = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: VidhiColors.primary, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: VidhiPhotoCircle(
        api: api,
        photoUrl: photoUrl,
        child: initials == null
            ? const Icon(
                Icons.person_rounded,
                size: 20,
                color: VidhiColors.white,
              )
            : Text(
                initials,
                style: const TextStyle(
                  color: VidhiColors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
    return GestureDetector(
      onTap: onTap,
      child: verified
          ? Stack(
              clipBehavior: Clip.none,
              children: [
                circle,
                const Positioned(
                  right: -3,
                  bottom: -3,
                  child: VidhiVerifiedTick(),
                ),
              ],
            )
          : circle,
    );
  }
}

class VidhiSkeletonList extends StatefulWidget {
  final int count;
  const VidhiSkeletonList({super.key, this.count = 4});

  @override
  State<VidhiSkeletonList> createState() => _VidhiSkeletonListState();
}

class _VidhiSkeletonListState extends State<VidhiSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, _) {
        final slide = _ctrl.value * 2 - 1; // -1.0 to 1.0
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.count,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (_, _) => Container(
            height: 92,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment(slide - 0.8, -0.2),
                end: Alignment(slide + 0.8, 0.2),
                colors: const [
                  Color(0xFFEDEDEE),
                  Color(0xFFF8FAFC),
                  Color(0xFFEDEDEE),
                ],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 14,
                        width: 140,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 10,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 10,
                        width: 90,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class VidhiStateView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const VidhiStateView({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: VidhiColors.primaryBg,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 36, color: VidhiColors.primary),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: VidhiColors.textPrimary,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  color: VidhiColors.textSecondary,
                ),
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 18),
              SizedBox(
                width: 180,
                child: VidhiButton(label: actionLabel!, onPressed: onAction),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class VidhiDropdownOption<T> {
  final T value;
  final String label;
  final IconData? icon;

  const VidhiDropdownOption({
    required this.value,
    required this.label,
    this.icon,
  });
}

class VidhiDropdown<T> extends StatelessWidget {
  final T value;
  final List<VidhiDropdownOption<T>> options;
  final ValueChanged<T> onChanged;
  final IconData? leadingIcon;
  final bool onDark;
  final bool compact;

  const VidhiDropdown({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.leadingIcon,
    this.onDark = false,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final fg = onDark ? Colors.white : VidhiColors.textPrimary;
    final bg = onDark ? Colors.white.withValues(alpha: 0.2) : VidhiColors.white;
    final border = onDark
        ? Colors.white.withValues(alpha: 0.35)
        : VidhiColors.border;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 14,
        vertical: compact ? 2 : 2,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(compact ? 20 : 12),
        border: Border.all(color: border),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: options.any((o) => o.value == value)
              ? value
              : options.first.value,
          isExpanded: !compact,
          isDense: compact,
          dropdownColor: VidhiColors.white,
          borderRadius: BorderRadius.circular(14),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: compact ? 18 : 22,
            color: fg,
          ),
          selectedItemBuilder: (_) => options
              .map(
                (o) => Row(
                  mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(
                        leadingIcon,
                        size: compact ? 15 : 18,
                        color: onDark ? Colors.white : VidhiColors.primary,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      o.label,
                      style: TextStyle(
                        color: fg,
                        fontSize: compact ? 12 : 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              )
              .toList(),
          items: options
              .map(
                (o) => DropdownMenuItem<T>(
                  value: o.value,
                  child: Row(
                    children: [
                      if (o.icon != null) ...[
                        Icon(o.icon, size: 18, color: VidhiColors.primary),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        o.label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: o.value == value
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: o.value == value
                              ? VidhiColors.primary
                              : VidhiColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          onChanged: (val) {
            if (val != null) onChanged(val);
          },
        ),
      ),
    );
  }
}

class VidhiSettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const VidhiSettingTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile.adaptive(
      contentPadding: EdgeInsets.zero,
      secondary: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: VidhiColors.primaryBg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: VidhiColors.primary),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: const TextStyle(
                fontSize: 12,
                color: VidhiColors.textSecondary,
              ),
            )
          : null,
      activeTrackColor: VidhiColors.primary,
      value: value,
      onChanged: onChanged,
    );
  }
}
