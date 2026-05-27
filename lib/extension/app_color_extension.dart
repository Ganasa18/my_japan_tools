import 'package:flutter/material.dart';
import 'package:my_japan_tools/theme/theme.dart';

extension AppColorExtension on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get blackWhiteColor {
    return Theme.of(this).brightness == Brightness.dark
        ? MyTheme.color.white
        : MyTheme.color.black;
  }

  Color get containerColor {
    return Theme.of(this).brightness == Brightness.dark
        ? const Color(0xff26262b)
        : MyTheme.color.white;
  }

  Color get backgroundColor {
    return Theme.of(this).brightness == Brightness.dark
        ? const Color(0xff121212)
        : MyTheme.color.white;
  }

  Color get greyDarkColor {
    return Theme.of(this).brightness == Brightness.dark
        ? const Color(0xffB0B3C1)
        : const Color(0xff8288A2);
  }
}
