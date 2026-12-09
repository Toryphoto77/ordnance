import 'package:flutter/material.dart';

import '../theme/ord_tokens.dart';

class OrdEmptyState extends StatelessWidget {
  const OrdEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.action,
  });

  final IconData icon;
  final String title;
  final String body;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(OrdSpace.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: OrdColors.surfaceRaised,
                borderRadius: BorderRadius.circular(OrdRadius.lg),
                border: Border.all(color: OrdColors.border),
              ),
              child: Icon(icon, size: 26, color: OrdColors.copper),
            ),
            const SizedBox(height: OrdSpace.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: OrdSpace.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 320),
              child: Text(
                body,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: OrdColors.textSecondary,
                      height: 1.5,
                    ),
              ),
            ),
            if (action != null) ...[
              const SizedBox(height: OrdSpace.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}
