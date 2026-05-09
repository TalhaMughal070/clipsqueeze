import 'package:flutter/material.dart';
import 'package:clip_squeeze/utils/size_config.dart';

/// Responsive spacing helpers
class Spacing {
  Spacing._();

  static Widget x(double val) =>
      SizedBox(width: SizeConfig.widthMultiplier * val);

  static Widget y(double val) =>
      SizedBox(height: SizeConfig.heightMultiplier * val);

  static EdgeInsets h(double val) => EdgeInsets.symmetric(
        horizontal: SizeConfig.widthMultiplier * val,
      );

  static EdgeInsets v(double val) => EdgeInsets.symmetric(
        vertical: SizeConfig.heightMultiplier * val,
      );

  static EdgeInsets all(double val) => EdgeInsets.all(
        SizeConfig.widthMultiplier * val,
      );

  static EdgeInsets only({
    double left = 0,
    double top = 0,
    double right = 0,
    double bottom = 0,
  }) =>
      EdgeInsets.only(
        left: SizeConfig.widthMultiplier * left,
        top: SizeConfig.heightMultiplier * top,
        right: SizeConfig.widthMultiplier * right,
        bottom: SizeConfig.heightMultiplier * bottom,
      );
}
