import 'package:flutter/material.dart';
import '../../../../core/utils/aqi_calculator.dart';
import '../../../../core/theme/app_colors.dart';

class HealthTipCard extends StatelessWidget {
  final double aqi;
  final AqiInfo aqiInfo;

  const HealthTipCard({super.key, required this.aqi, required this.aqiInfo});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: aqiInfo.color.withOpacity(0.1),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: aqiInfo.color.withOpacity(0.3)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.health_and_safety, color: aqiInfo.color, size: 32),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Health Tip',
                    style: TextStyle(
                      color: aqiInfo.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    AqiCalculator.getHealthTip(aqi),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
