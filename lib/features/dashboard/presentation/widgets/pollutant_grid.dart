import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class PollutantGrid extends StatelessWidget {
  final double pm25;
  final double co;
  final double temp;
  final double humidity;
  final bool isWide;

  const PollutantGrid({
    super.key,
    required this.pm25,
    required this.co,
    required this.temp,
    required this.humidity,
    this.isWide = false,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: isWide ? 4 : 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: isWide ? 1.2 : 1.5,
      children: [
        _buildItem(context, 'PM2.5', '${pm25.toStringAsFixed(1)} µg/m³', Icons.blur_on),
        _buildItem(context, 'CO/VOC', '${co.toStringAsFixed(1)} ppm', Icons.cloud_outlined),
        _buildItem(context, 'Temp', '${temp.toStringAsFixed(1)} °C', Icons.thermostat_outlined),
        _buildItem(context, 'Humidity', '${humidity.toStringAsFixed(1)} %', Icons.water_drop_outlined),
      ],
    );
  }

  Widget _buildItem(BuildContext context, String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 24, color: AppColors.primaryLight),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
