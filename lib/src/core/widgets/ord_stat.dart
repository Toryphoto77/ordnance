import 'package:flutter/material.dart';

import '../theme/ord_theme.dart';
import '../theme/ord_tokens.dart';

class OrdStat extends StatelessWidget {
  const OrdStat({
    super.key,
    required this.label,
    required this.value,
    this.unit,
    this.emphasis = false,
    this.alignment = CrossAxisAlignment.start,
  });

  final String label;
  final String value;
  final String? unit;
  final bool emphasis;
  final CrossAxisAlignment alignment;

  @override
  Widget build(BuildContext context) {
    final numberStyle = Theme.of(context).textTheme.headlineSmall?.copyWith(
          fontFeatures: kTabularFigures,
          fontWeight: FontWeight.w600,
          color: emphasis ? OrdColors.copper : OrdColors.textPrimary,
          height: 1.1,
        );
    return Column(
      crossAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: OrdColors.textMuted,
                fontSize: 10,
                letterSpacing: 1.1,
              ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: OrdSpace.xs),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(value, style: numberStyle),
            if (unit != null) ...[
              const SizedBox(width: 4),
              Text(
                unit!,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: OrdColors.textSecondary,
                      fontFeatures: kTabularFigures,
                    ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
