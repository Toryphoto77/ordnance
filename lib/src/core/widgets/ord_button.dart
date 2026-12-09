import 'package:flutter/material.dart';

import '../theme/ord_tokens.dart';

enum OrdButtonVariant { primary, secondary, danger }

class OrdButton extends StatelessWidget {
  const OrdButton({
    super.key,
    required this.label,
    this.onPressed,
    this.icon,
    this.variant = OrdButtonVariant.primary,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final OrdButtonVariant variant;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final isPrimary = variant == OrdButtonVariant.primary;
    final background = switch (variant) {
      OrdButtonVariant.primary => OrdColors.copper,
      OrdButtonVariant.secondary => Colors.transparent,
      OrdButtonVariant.danger => OrdColors.danger,
    };
    final foreground = switch (variant) {
      OrdButtonVariant.primary => const Color(0xFF120C07),
      OrdButtonVariant.secondary => OrdColors.textPrimary,
      OrdButtonVariant.danger => Colors.white,
    };

    final child = FilledButton.icon(
      onPressed: onPressed,
      icon: icon == null ? null : Icon(icon, size: 18),
      label: Text(label),
      style: FilledButton.styleFrom(
        backgroundColor: background,
        foregroundColor: foreground,
        disabledBackgroundColor:
            isPrimary ? OrdColors.copperDim : Colors.transparent,
        disabledForegroundColor: OrdColors.textMuted,
        side: isPrimary
            ? null
            : BorderSide(color: OrdColors.borderStrong, width: 1),
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(OrdRadius.md),
        ),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    );

    return expand ? SizedBox(width: double.infinity, child: child) : child;
  }
}
