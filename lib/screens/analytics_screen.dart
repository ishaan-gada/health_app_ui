import 'package:flutter/material.dart';
import 'package:health_app/components/analytics_widget.dart';
import 'package:health_app/components/date_selector_widget.dart';
import 'package:health_app/constants.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.lightgrey.color,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 25),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'December 2025',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: ThemeColors.black.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 12),
                DateSelectorWidget(),
                const SizedBox(height: 24),
                Text(
                  'Today Report',
                  textAlign: TextAlign.start,
                  style: TextStyle(
                    color: ThemeColors.black.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  spacing: 24,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 70,
                          width: 112,
                          decoration: BoxDecoration(
                            color: ThemeColors.neutral1.color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Active calories',
                                style: TextStyle(
                                  color: ThemeColors.neutral4.color,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(height: 1),
                              Text(
                                '645 Cal',
                                style: TextStyle(
                                  color: ThemeColors.black.color,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 18,
                                ),
                                textAlign: TextAlign.start,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 132,
                          width: 112,
                          decoration: BoxDecoration(
                            color: ThemeColors.mauve300.color,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Training time',
                                style: TextStyle(
                                  color: ThemeColors.black.color,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.start,
                              ),
                              const SizedBox(height: 16),
                              Center(
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 74,
                                      height: 74,
                                      child: CircularProgressIndicator(
                                        strokeCap: StrokeCap.butt,
                                        backgroundColor: ThemeColors
                                            .mauve700
                                            .color
                                            .withAlpha(180),
                                        strokeWidth: 12,
                                        value: 20.0 / 100.0,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                              ThemeColors.neutral1.color,
                                            ),
                                        color: ThemeColors.neutral1.color,
                                        semanticsValue: "80%",
                                      ),
                                    ),
                                    Text(
                                      '80%',
                                      style: TextStyle(
                                        color: ThemeColors.black.color,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 18,
                                      ),
                                      textAlign: TextAlign.start,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    AnalyticsWidget(
                      bgColor: ThemeColors.black.color,
                      iconColor: ThemeColors.black.color,
                      iconBgColor: ThemeColors.neutral1.color,
                      textColor: ThemeColors.neutral1.color,
                      path: AppImages.map.path,
                      title: 'Cycling',
                      height: 218,
                      width: 222,
                      imageHeight: 125,
                      imageWidth: 200,
                      icon: Icons.pedal_bike_outlined,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  spacing: 24,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnalyticsWidget(
                      bgColor: Color(0xffFFEBEB),
                      iconColor: Color(0xffA80000),
                      iconBgColor: Color(0xffF9B9B9),
                      textColor: ThemeColors.black.color,
                      path: AppImages.heartrate.path,
                      title: 'Heart Rate',
                      height: 170,
                      width: 200,
                      imageHeight: 78,
                      imageWidth: 175,
                      icon: Icons.favorite_border,
                      imageBgColor: ThemeColors.neutral1.color,
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          height: 100,
                          width: 135,
                          decoration: BoxDecoration(
                            color: Color(0xffFFEDD1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ListTile(
                                leading: Container(
                                  height: 28,
                                  width: 28,
                                  decoration: BoxDecoration(
                                    color: Color(0xffFCC46F),
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.trending_up,
                                      color: Color(0xff865A19),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  'Steps',
                                  style: TextStyle(
                                    color: ThemeColors.black.color,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                              Center(
                                child: Text(
                                  '999/2000',
                                  style: TextStyle(
                                    color: ThemeColors.black.color,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              Center(
                                child: SizedBox(
                                  width: 112,
                                  height: 12,
                                  child: LinearProgressIndicator(
                                    backgroundColor: Color(0xffFFE8C6),
                                    value: 50.0 / 100.0,
                                    borderRadius: BorderRadius.circular(12),
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Color(0xffFCC46F),
                                    ),
                                    color: ThemeColors.neutral1.color,
                                    semanticsValue: "80%",
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        Container(
                          height: 50,
                          width: 135,
                          decoration: BoxDecoration(
                            color: Color(0xffF6CFCF),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          padding: EdgeInsets.all(12),
                          child: Center(
                            child: Text(
                              'Keep it Up!',
                              style: TextStyle(
                                color: ThemeColors.black.color,
                                fontWeight: FontWeight.w500,
                                fontSize: 18,
                              ),
                              textAlign: TextAlign.start,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  spacing: 4,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnalyticsWidget(
                      bgColor: Color(0xffEFE2FF),
                      iconColor: Color(0xff3D275A),
                      iconBgColor: Color(0xffD6BBF8),
                      textColor: ThemeColors.black.color,
                      path: AppImages.sleep.path,
                      title: 'Sleep',
                      height: 128,
                      width: 178,
                      imageHeight: 43,
                      imageWidth: 130,
                      icon: Icons.bedtime_outlined,
                      spacing: 2,
                    ),
                    AnalyticsWidget(
                      bgColor: Color(0xffD8E6EC),
                      iconColor: Color(0xff2B4855),
                      iconBgColor: Color(0xffAED1E0),
                      textColor: ThemeColors.black.color,
                      path: AppImages.waterWidget.path,
                      title: 'water',
                      height: 128,
                      width: 178,
                      imageHeight: 46,
                      imageWidth: 158,
                      icon: Icons.water_drop_outlined,
                      spacing: 2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
