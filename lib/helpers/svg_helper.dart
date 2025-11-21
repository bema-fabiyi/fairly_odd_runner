import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SvgHelper extends StatelessWidget {
  const SvgHelper({super.key, required this.svg});
  final String svg;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      svg,
      width: 30,
      height: 30,
    );
  }
}
