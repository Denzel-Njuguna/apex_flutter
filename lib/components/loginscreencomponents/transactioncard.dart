import 'package:apex_flutter/constants/appcolors.dart';
import 'package:flutter/material.dart';

class Transactioncard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double? elevation;
  final EdgeInsets? padding;

  const Transactioncard({
    super.key,
    required this.child,
    required this.onTap,
    this.elevation,
    this.padding,
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardtheme = theme.cardTheme;
    final elevation = cardtheme.elevation;
    final borderradius = BorderRadius.circular(12);
    const padding = Distances.edgeinsets;
    return Card(
      elevation: elevation,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderradius,
        child: Padding(padding: EdgeInsets.all(padding), child: child),
      ),
    );
  }
}
