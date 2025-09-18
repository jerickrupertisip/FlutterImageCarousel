import 'dart:ui';

class MUIColors {
  static Color createColor(String hex) {
    return Color(int.parse("0xff${hex.substring(1)}"));
  }
  static Color gray = createColor("#9e9e9e");
  static Color gray50 = createColor("#fafafa");
  static Color blue = createColor("#2196f3");
  static Color blue500 = createColor("#2196f3");

}