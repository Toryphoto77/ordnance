import 'package:flutter/material.dart';

import '../theme/ord_tokens.dart';

class OrdCard extends StatelessWidget {
  const OrdCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(OrdSpace.lg),
    this.onTap,
    this.highlight = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: OrdColors.surface,
        borderRadius: BorderRadius.circular(OrdRadius.lg),
        border: Border.all(
          color: highlight ? OrdColors.copperDim : OrdColors.border,
        ),
      ),
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(OrdRadius.lg),
        child: content,
      ),
    );
  }
}
