import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:airwatch_mukono/core/theme/app_colors.dart';
import 'package:airwatch_mukono/core/utils/aqi_calculator.dart';
import 'widgets/aqi_card.dart';
import 'widgets/pollutant_grid.dart';
import 'widgets/health_tip_card.dart';
import 'package:airwatch_mukono/features/reports/presentation/report_screen.dart';
import 'package:airwatch_mukono/features/auth/presentation/login_screen.dart';

import 'providers/aqi_provider.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  final bool _isLoggedIn = false; // Mock auth state

  @override
  Widget build(BuildContext context) {
    final aqiData = ref.watch(aqiDataProvider);
    final double currentAqi = aqiData['aqi'];
    final double pm25 = aqiData['pm25'];
    final double co = aqiData['co'];
    final double temp = aqiData['temp'];
    final double humidity = aqiData['humidity'];

    final aqiInfo = AqiCalculator.getAqiInfo(currentAqi);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Mukono AirWatch'),
            Text(
              'Real-time air quality monitoring',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          if (!_isLoggedIn)
            TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
              child: const Text('Login'),
            )
          else
            IconButton(
              icon: const Icon(Icons.person_outline),
              onPressed: () {},
            ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;

          return RefreshIndicator(
            onRefresh: () async {
              await Future.delayed(const Duration(seconds: 1));
            },
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 1000),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (isWide)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: AqiCard(aqi: currentAqi, aqiInfo: aqiInfo)),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 2,
                              child: Column(
                                children: [
                                  PollutantGrid(
                                    pm25: pm25,
                                    co: co,
                                    temp: temp,
                                    humidity: humidity,
                                    isWide: true,
                                  ),
                                  const SizedBox(height: 16),
                                  HealthTipCard(aqi: currentAqi, aqiInfo: aqiInfo),
                                ],
                              ),
                            ),
                          ],
                        )
                      else
                        Column(
                          children: [
                            AqiCard(aqi: currentAqi, aqiInfo: aqiInfo),
                            const SizedBox(height: 16),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Pollutants & Weather',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            PollutantGrid(
                              pm25: pm25,
                              co: co,
                              temp: temp,
                              humidity: humidity,
                            ),
                            const SizedBox(height: 16),
                            HealthTipCard(aqi: currentAqi, aqiInfo: aqiInfo),
                          ],
                        ),
                      if (!_isLoggedIn) ...[
                        const SizedBox(height: 24),
                        _buildLoginBanner(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: () {
          if (!_isLoggedIn) {
            _showAuthRequiredDialog();
          } else {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ReportScreen()),
            );
          }
        },
        icon: const Icon(Icons.report_problem_outlined, color: Colors.white),
        label: const Text('Report Issue', style: TextStyle(color: Colors.white)),
      ),
    );
  }

  Widget _buildLoginBanner() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline, color: AppColors.primary),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Login to save locations and get personalized alerts.',
              style: TextStyle(fontSize: 14),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }

  void _showAuthRequiredDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Authentication Required'),
        content: const Text('You need an account to report air quality issues.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
            child: const Text('Login'),
          ),
        ],
      ),
    );
  }
}
