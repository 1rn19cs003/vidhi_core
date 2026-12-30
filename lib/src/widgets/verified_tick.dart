import 'package:flutter/material.dart';

import '../i18n/vidhi_text.dart';

/// A small green tick: this Pandit is live and every paper has been checked.
class VidhiVerifiedTick extends StatelessWidget {
  /// Diameter of the tick.
  final double size;

  /// Creates the tick.
  const VidhiVerifiedTick({super.key, this.size = 16});

  @override
  Widget build(BuildContext context) => Tooltip(
    message: tr('Verified: photo, ID and references checked'),
    child: Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFF16A34A),
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: size * 0.08),
      ),
      child: Icon(Icons.check_rounded, size: size * 0.7, color: Colors.white),
    ),
  );
}

/// A Pandit's name with the green tick right after it.
class VidhiVerifiedName extends StatelessWidget {
  /// The name to show.
  final String name;

  /// Whether the tick is shown.
  final bool verified;

  /// Style of the name.
  final TextStyle? style;

  /// Creates the name.
  const VidhiVerifiedName(
    this.name, {
    super.key,
    required this.verified,
    this.style,
  });

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Flexible(child: Text(name, style: style)),
      if (verified) ...[const SizedBox(width: 5), const VidhiVerifiedTick()],
    ],
  );
}
