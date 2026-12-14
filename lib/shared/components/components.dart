import 'package:material_ui/material_ui.dart';
import 'package:sibha_app/shared/constants/constant_colors.dart';


LinearGradient buildGradientApp() {
  return LinearGradient(
      begin: AlignmentDirectional.topCenter,
      end: AlignmentDirectional.bottomCenter,
      colors: [
        ConstantColors.gradColor1,
        ConstantColors.gradColor2,
      ]);
}