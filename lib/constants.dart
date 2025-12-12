import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart'; // Import for AssetImage

enum ThemeColors {
  lavender,
  lime,
  lime100,
  lime200,
  lime500,
  lime700,
  lime900,

  mauve,
  mauve100,
  mauve300,
  mauve500,
  mauve700,
  mauve900,

  slateGreen,
  slateGreen100,
  slateGreen200,
  slateGreen500,
  slateGreen700,
  slateGreen900,

  neutral1,
  neutral2,
  neutral3,
  neutral4,
  neutral5,
  neutral6,

  black,
  malachite,
  red,
  neon,
  indigo,
  amber,
  lightgrey,
}

extension ThemeColorExtension on ThemeColors {
  Color get color {
    switch (this) {
      case ThemeColors.lavender:
        return const Color(0xff322275);
      case ThemeColors.indigo:
        return const Color.fromARGB(255, 153, 153, 227);
      case ThemeColors.mauve:
        return const Color(0xFFC9B3F4);
      case ThemeColors.mauve100:
        return const Color(0xFFF7F0FE);
      case ThemeColors.mauve300:
        return const Color(0xFFE3D3FB);
      case ThemeColors.mauve500:
        return const Color(0xFFC9B3F4);
      case ThemeColors.mauve700:
        return const Color(0xFF715AAF);
      case ThemeColors.mauve900:
        return const Color(0xFF322275);
      case ThemeColors.slateGreen:
        return const Color(0xFF2A4B4E);
      case ThemeColors.slateGreen100:
        return const Color(0xFFDFF6F0);
      case ThemeColors.slateGreen200:
        return const Color(0xFF91C9C5);
      case ThemeColors.slateGreen500:
        return const Color(0xFF2A4B4E);
      case ThemeColors.slateGreen700:
        return const Color(0xFF152F38);
      case ThemeColors.slateGreen900:
        return const Color(0xFF081925);
      case ThemeColors.lime:
        return const Color(0xFFB3F00D);
      case ThemeColors.lime100:
        return const Color(0xFFF6FECE);
      case ThemeColors.lime200:
        return const Color(0xFFDCFA6C);
      case ThemeColors.lime500:
        return const Color(0xFFB3F00D);
      case ThemeColors.lime700:
        return const Color(0xFF76AC06);
      case ThemeColors.lime900:
        return const Color(0xFF487302);

      case ThemeColors.neutral1:
        return const Color(0xFFFFFFFF);
      case ThemeColors.neutral2:
        return const Color(0xFFCACACA);
      case ThemeColors.neutral3:
        return const Color(0xFF989898);
      case ThemeColors.neutral4:
        return const Color(0xFF5B5B5B);
      case ThemeColors.neutral5:
        return const Color(0xFF424242);
      case ThemeColors.neutral6:
        return const Color(0xFF121212);

      case ThemeColors.malachite:
        return const Color(0xFF003033);
      case ThemeColors.black:
        return const Color(0xFF051011);
      case ThemeColors.neon:
        return const Color.fromARGB(255, 57, 255, 20).withValues(alpha: 0.5);
      case ThemeColors.red:
        return const Color.fromARGB(255, 255, 20, 20).withValues(alpha: 0.5);
      case ThemeColors.amber:
        return const Color.fromARGB(255, 229, 167, 10);
      case ThemeColors.lightgrey:
        return const Color(0xffF7F6FA);
      default:
        return Colors.black;
    }
  }
}

enum AppImages {
  banner,
  expGrid1,
  expGrid2,
  expGrid3,
  expGrid4,
  expSide1,
  expSide2,
  heartrate,
  homeLong1,
  homeLong2,
  homeLong3,
  homeSide1,
  homeSide2,
  map,
  sleep,
  waterWidget,
  water,
}

extension AppImagesExtension on AppImages {
  // Utility to get the AssetImage object
  AssetImage get assetImage {
    return AssetImage(path);
  }

  // Utility to get the raw asset path string
  String get path {
    switch (this) {
      case AppImages.banner:
        return 'assets/banner.png';
      case AppImages.expGrid1:
        return 'assets/exp_grid_1.png';
      case AppImages.expGrid2:
        return 'assets/exp_grid_2.png';
      case AppImages.expGrid3:
        return 'assets/exp_grid_3.png';
      case AppImages.expGrid4:
        return 'assets/exp_grid_4.png';
      case AppImages.expSide1:
        return 'assets/exp_side_1.png';
      case AppImages.expSide2:
        return 'assets/exp_side_2.png';
      case AppImages.heartrate:
        return 'assets/Heartrate.png'; // Case sensitive
      case AppImages.homeLong1:
        return 'assets/home_long_1.png';
      case AppImages.homeLong2:
        return 'assets/home_long_2.png';
      case AppImages.homeLong3:
        return 'assets/home_long_3.png';
      case AppImages.homeSide1:
        return 'assets/home_side_1.png';
      case AppImages.homeSide2:
        return 'assets/home_side_2.png';
      case AppImages.map:
        return 'assets/Map.png'; // Case sensitive
      case AppImages.sleep:
        return 'assets/Sleep.png'; // Case sensitive
      case AppImages.waterWidget:
        return 'assets/water_widget.png';
      case AppImages.water:
        return 'assets/Water.png'; // Case sensitive
    }
  }
}
