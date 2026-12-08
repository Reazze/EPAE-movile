import 'package:flutter/material.dart';

import '../constants/app_assets.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({this.width = 240, super.key});

  final double width;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        AppAssets.logo,
        width: width,
        fit: BoxFit.contain,
        filterQuality: FilterQuality.high,
        semanticLabel: 'Logotipo del CETPRO EPAE',
      ),
    );
  }
}