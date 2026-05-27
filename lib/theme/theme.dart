import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/app_theme.dart';

import 'color_theme.dart';
import 'text_style_theme.dart';

TextStyle defaultTextStyle(BuildContext context) {
  return Style().latin();
}

const double defaultPadding = MyTheme.defaultPadding;

class MyTheme {
  static ThemeData theme = AppTheme.darkTheme;

  // Padding
  static const double defaultPadding = 20.0;

  // Colors
  static PColor color = PColor();

  // Text Style
  static Style style = Style();
}
