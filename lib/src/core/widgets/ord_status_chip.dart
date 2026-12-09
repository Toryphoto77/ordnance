import 'package:flutter/material.dart';

import '../theme/ord_tokens.dart';

enum OrdStatusTone { verified, warning, danger, neutral }

class OrdStatusChip extends StatelessWidget {
  const OrdStatusChip({
    super.key,
    required this.label,
    this.tone = OrdStatusTone.neutral,
  });

  final String label;
  final OrdStatusTone tone;

  @override
  Widget build(BuildContext context) {
    final color = switch (tone) {
      OrdStatusTone.verified => OrdColors.success,
      OrdStatusTone.warning => OrdColors.warning,
      OrdStatusTone.danger => OrdColors.danger,
      OrdStatusTone.neutral => OrdColors.textSecondary,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(OrdRadius.sm),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}
