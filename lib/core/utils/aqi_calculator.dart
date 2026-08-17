import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum AqiLevel { good, moderate, sensitive, unhealthy, veryUnhealthy, hazardous }

class AqiInfo {
  final AqiLevel level;
  final String label;
  final Color color;

  AqiInfo({required this.level, required this.label, required this.color});
}

class AqiCalculator {
  static AqiInfo getAqiInfo(double aqi) {
    if (aqi <= 50) {
      return AqiInfo(level: AqiLevel.good, label: 'Good', color: AppColors.aqiGood);
    } else if (aqi <= 100) {
      return AqiInfo(level: AqiLevel.moderate, label: 'Moderate', color: AppColors.aqiModerate);
    } else if (aqi <= 150) {
      return AqiInfo(level: AqiLevel.sensitive, label: 'Sensitive Groups', color: AppColors.aqiSensitive);
    } else if (aqi <= 200) {
      return AqiInfo(level: AqiLevel.unhealthy, label: 'Unhealthy', color: AppColors.aqiUnhealthy);
    } else if (aqi <= 300) {
      return AqiInfo(level: AqiLevel.veryUnhealthy, label: 'Very Unhealthy', color: AppColors.aqiVeryUnhealthy);
    } else {
      return AqiInfo(level: AqiLevel.hazardous, label: 'Hazardous', color: AppColors.aqiHazardous);
    }
  }

  static String getHealthTip(double aqi) {
    if (aqi <= 50) {
      return 'Air quality is satisfactory, and air pollution poses little or no risk.';
    } else if (aqi <= 100) {
      return 'Air quality is acceptable. However, there may be a risk for some people, particularly those who are unusually sensitive to air pollution.';
    } else if (aqi <= 150) {
      return 'Members of sensitive groups may experience health effects. The general public is less likely to be affected.';
    } else if (aqi <= 200) {
      return 'Some members of the general public may experience health effects; members of sensitive groups may experience more serious health effects. Avoid outdoor activity.';
    } else if (aqi <= 300) {
      return 'Health alert: The risk of health effects is increased for everyone. Avoid outdoor activity.';
    } else {
      return 'Health warning of emergency conditions: everyone is more likely to be affected. Stay indoors.';
    }
  }
}
