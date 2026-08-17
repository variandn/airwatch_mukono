import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../auth/presentation/login_screen.dart';
import '../../auth/presentation/register_screen.dart';
import '../../dashboard/presentation/main_navigation.dart';
import '../../../core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late final AnimationController _heroController;
  late final AnimationController _pulseController;
  late final AnimationController _staggerController;

  late final Animation<double> _heroFade;
  late final Animation<Offset> _heroSlide;
  late final Animation<double> _pulseSc;

  // Mock live preview data
  final double _mockAqi = 72;
  final String _mockLocation = 'Mukono Central';
  final List<Map<String, dynamic>> _stats = [
    {'label': 'PM2.5', 'value': '38.4', 'unit': 'µg/m³', 'icon': Icons.blur_on_rounded, 'color': Color(0xFF0F6E5E)},
    {'label': 'CO/VOC', 'value': '1.2', 'unit': 'ppm', 'icon': Icons.cloud_rounded, 'color': Color(0xFF1D4E89)},
    {'label': 'Temperature', 'value': '26.5', 'unit': '°C', 'icon': Icons.thermostat_rounded, 'color': Color(0xFFE67E22)},
    {'label': 'Humidity', 'value': '61.0', 'unit': '%', 'icon': Icons.water_drop_rounded, 'color': Color(0xFF2ECC71)},
    {'label': 'Locations', 'value': '12', 'unit': 'active', 'icon': Icons.location_on_rounded, 'color': Color(0xFF8E44AD)},
  ];

  final List<Map<String, dynamic>> _features = [
    {
      'icon': Icons.sensors_rounded,
      'title': 'Real-Time Monitoring',
      'desc': 'Live AQI readings from sensors across Mukono District, updated every 5 minutes.',
      'color': Color(0xFF0F6E5E),
      'bg': Color(0xFFE8F5F2),
    },
    {
      'icon': Icons.analytics_rounded,
      'title': 'Historical Trends',
      'desc': 'Explore pollution trends over days, weeks and months with interactive charts.',
      'color': Color(0xFF1D4E89),
      'bg': Color(0xFFE8EEF6),
    },
    {
      'icon': Icons.campaign_rounded,
      'title': 'Community Reports',
      'desc': 'Report dust, odours or smoke events. Together we build a cleaner Mukono.',
      'color': Color(0xFFE67E22),
      'bg': Color(0xFFFDF2E9),
    },
  ];

  final List<Map<String, dynamic>> _aqiScale = [
    {'label': 'Good', 'range': '0–50', 'color': AppColors.aqiGood},
    {'label': 'Moderate', 'range': '51–100', 'color': AppColors.aqiModerate},
    {'label': 'Sensitive', 'range': '101–150', 'color': AppColors.aqiSensitive},
    {'label': 'Unhealthy', 'range': '151–200', 'color': AppColors.aqiUnhealthy},
    {'label': 'Very Unhealthy', 'range': '201–300', 'color': AppColors.aqiVeryUnhealthy},
    {'label': 'Hazardous', 'range': '301+', 'color': AppColors.aqiHazardous},
  ];

  @override
  void initState() {
    super.initState();

    _heroController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))
      ..repeat(reverse: true);
    _staggerController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));

    _heroFade = CurvedAnimation(parent: _heroController, curve: Curves.easeOut);
    _heroSlide = Tween<Offset>(begin: const Offset(0, 0.12), end: Offset.zero)
        .animate(CurvedAnimation(parent: _heroController, curve: Curves.easeOutCubic));
    _pulseSc = Tween<double>(begin: 1.0, end: 1.08)
        .animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));

    Future.delayed(const Duration(milliseconds: 100), () {
      _heroController.forward();
      _staggerController.forward();
    });
  }

  @override
  void dispose() {
    _heroController.dispose();
    _pulseController.dispose();
    _staggerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 600;
          final isDesktop = constraints.maxWidth > 900;
          final maxContent = 1000.0;

          return CustomScrollView(
            slivers: [
              // ── Hero Section ──────────────────────────────────────────────
              SliverToBoxAdapter(
                child: _HeroSection(
                  heroFade: _heroFade,
                  heroSlide: _heroSlide,
                  pulseSc: _pulseSc,
                  mockAqi: _mockAqi,
                  mockLocation: _mockLocation,
                  isWide: isWide,
                  onLogin: _goToLogin,
                  onRegister: _goToRegister,
                  onGuest: _continueAsGuest,
                ),
              ),

              // ── Live Stats Strip ─────────────────────────────────────────
              SliverToBoxAdapter(
                child: _LiveStatsStrip(
                  stats: _stats,
                  staggerController: _staggerController,
                  maxWidth: maxContent,
                ),
              ),

              // ── Feature Highlights ────────────────────────────────────────
              SliverToBoxAdapter(
                child: _FeatureSection(
                  features: _features,
                  isWide: isWide,
                  isDesktop: isDesktop,
                  maxWidth: maxContent,
                ),
              ),

              // ── AQI Scale Legend ──────────────────────────────────────────
              SliverToBoxAdapter(
                child: _AqiScaleSection(aqiScale: _aqiScale, maxWidth: maxContent),
              ),

              // ── Mukono Spotlight Banner ───────────────────────────────────
              SliverToBoxAdapter(
                child: _MukonoSpotlight(isWide: isWide, maxWidth: maxContent),
              ),

              // ── Bottom CTA ────────────────────────────────────────────────
              SliverToBoxAdapter(
                child: _BottomCta(
                  onLogin: _goToLogin,
                  onRegister: _goToRegister,
                  onGuest: _continueAsGuest,
                  maxWidth: maxContent,
                ),
              ),

              const SliverToBoxAdapter(child: SizedBox(height: 48)),
            ],
          );
        },
      ),
    );
  }

  void _goToLogin() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, a, __) => const LoginScreen(fromHome: true),
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _goToRegister() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, a, __) => const RegisterScreen(fromHome: true),
        transitionsBuilder: (_, anim, __, child) => SlideTransition(
          position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
              .animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
          child: child,
        ),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  void _continueAsGuest() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, a, __) => const MainNavigationScreen(isGuest: true),
        transitionsBuilder: (_, anim, __, child) => FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Hero Section
// ─────────────────────────────────────────────────────────────────────────────
class _HeroSection extends StatelessWidget {
  final Animation<double> heroFade;
  final Animation<Offset> heroSlide;
  final Animation<double> pulseSc;
  final double mockAqi;
  final String mockLocation;
  final bool isWide;
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  final VoidCallback onGuest;

  const _HeroSection({
    required this.heroFade,
    required this.heroSlide,
    required this.pulseSc,
    required this.mockAqi,
    required this.mockLocation,
    required this.isWide,
    required this.onLogin,
    required this.onRegister,
    required this.onGuest,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final heroHeight = isWide ? screenHeight * 0.58 : screenHeight * 0.68;

    return Container(
      height: heroHeight,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF0A4A3F),
            Color(0xFF0F6E5E),
            Color(0xFF1B5E7A),
            Color(0xFF1D4E89),
          ],
          stops: [0.0, 0.35, 0.65, 1.0],
        ),
      ),
      child: Stack(
        children: [
          // Decorative background circles
          ..._buildDecorativeCircles(isWide),

          // Content
          SafeArea(
            child: FadeTransition(
              opacity: heroFade,
              child: SlideTransition(
                position: heroSlide,
                child: isWide ? _wideLayout(context) : _mobileLayout(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildDecorativeCircles(bool wide) {
    return [
      Positioned(
        top: -60,
        right: -40,
        child: _DecorativeCircle(size: 220, opacity: 0.08),
      ),
      Positioned(
        bottom: -80,
        left: -60,
        child: _DecorativeCircle(size: 300, opacity: 0.06),
      ),
      Positioned(
        top: 80,
        left: wide ? 60 : -30,
        child: _DecorativeCircle(size: 120, opacity: 0.05),
      ),
    ];
  }

  Widget _mobileLayout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
          _AqiGlobe(aqi: mockAqi, pulse: pulseSc, size: 150),
          const SizedBox(height: 28),
          _HeroText(location: mockLocation),
          const SizedBox(height: 36),
          _HeroCtas(onLogin: onLogin, onRegister: onRegister, onGuest: onGuest),
        ],
      ),
    );
  }

  Widget _wideLayout(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 5,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _HeroText(location: mockLocation, isWide: true),
                    const SizedBox(height: 36),
                    _HeroCtas(onLogin: onLogin, onRegister: onRegister, onGuest: onGuest, wide: true),
                  ],
                ),
              ),
              const SizedBox(width: 40),
              Expanded(
                flex: 4,
                child: Center(child: _AqiGlobe(aqi: mockAqi, pulse: pulseSc, size: 200)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DecorativeCircle extends StatelessWidget {
  final double size;
  final double opacity;
  const _DecorativeCircle({required this.size, required this.opacity});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }
}

class _AqiGlobe extends StatelessWidget {
  final double aqi;
  final Animation<double> pulse;
  final double size;

  const _AqiGlobe({required this.aqi, required this.pulse, required this.size});

  @override
  Widget build(BuildContext context) {
    const aqiColor = Color(0xFFF1C40F); // Moderate for preview

    return ScaleTransition(
      scale: pulse,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          Container(
            width: size + 30,
            height: size + 30,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.15), width: 2),
            ),
          ),
          // Circular progress
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: (aqi / 300).clamp(0.0, 1.0),
              strokeWidth: size * 0.075,
              backgroundColor: Colors.white.withOpacity(0.15),
              valueColor: const AlwaysStoppedAnimation<Color>(aqiColor),
              strokeCap: StrokeCap.round,
            ),
          ),
          // Inner content
          Container(
            width: size - 20,
            height: size - 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.08),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  aqi.toInt().toString(),
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: size * 0.3,
                    fontWeight: FontWeight.bold,
                    height: 1,
                  ),
                ),
                Text(
                  'AQI',
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: size * 0.1,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: aqiColor.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'MODERATE',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: size * 0.065,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  final String location;
  final bool isWide;
  const _HeroText({required this.location, this.isWide = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isWide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        // Live badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF2ECC71),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'LIVE · $location',
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Breathe Better,\nLive Smarter.',
          textAlign: isWide ? TextAlign.left : TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: isWide ? 40 : 32,
            fontWeight: FontWeight.bold,
            height: 1.15,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Real-time air quality monitoring for Mukono District.\nProtect your family with accurate data and smart alerts.',
          textAlign: isWide ? TextAlign.left : TextAlign.center,
          style: GoogleFonts.inter(
            color: Colors.white.withOpacity(0.8),
            fontSize: 14,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _HeroCtas extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  final VoidCallback onGuest;
  final bool wide;

  const _HeroCtas({
    required this.onLogin,
    required this.onRegister,
    required this.onGuest,
    this.wide = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttons = Row(
      mainAxisAlignment: wide ? MainAxisAlignment.start : MainAxisAlignment.center,
      children: [
        _GlowButton(
          label: 'Get Started',
          onTap: onRegister,
          primary: true,
        ),
        const SizedBox(width: 12),
        _GlowButton(
          label: 'Sign In',
          onTap: onLogin,
          primary: false,
        ),
      ],
    );

    return Column(
      crossAxisAlignment: wide ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        buttons,
        const SizedBox(height: 16),
        GestureDetector(
          onTap: onGuest,
          child: Text(
            'Continue as Guest  →',
            style: GoogleFonts.inter(
              color: Colors.white.withOpacity(0.7),
              fontSize: 13,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
              decorationColor: Colors.white.withOpacity(0.4),
            ),
          ),
        ),
      ],
    );
  }
}

class _GlowButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool primary;
  const _GlowButton({required this.label, required this.onTap, required this.primary});

  @override
  State<_GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<_GlowButton> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.95).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) {
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () => _ctrl.reverse(),
      child: ScaleTransition(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          decoration: BoxDecoration(
            color: widget.primary ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: Colors.white,
              width: widget.primary ? 0 : 1.5,
            ),
            boxShadow: widget.primary
                ? [
                    BoxShadow(
                      color: Colors.white.withOpacity(0.25),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : [],
          ),
          child: Text(
            widget.label,
            style: GoogleFonts.inter(
              color: widget.primary ? AppColors.primary : Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Live Stats Strip
// ─────────────────────────────────────────────────────────────────────────────
class _LiveStatsStrip extends StatelessWidget {
  final List<Map<String, dynamic>> stats;
  final AnimationController staggerController;
  final double maxWidth;

  const _LiveStatsStrip({
    required this.stats,
    required this.staggerController,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Live Preview',
                  style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2ECC71).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2ECC71),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Live',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF2ECC71),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: stats.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final delay = i * 0.15;
                return AnimatedBuilder(
                  animation: staggerController,
                  builder: (context, child) {
                    final progress = ((staggerController.value - delay) / (1 - delay)).clamp(0.0, 1.0);
                    return Opacity(
                      opacity: progress,
                      child: Transform.translate(
                        offset: Offset(0, 20 * (1 - progress)),
                        child: child,
                      ),
                    );
                  },
                  child: _StatChip(stat: stats[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final Map<String, dynamic> stat;
  const _StatChip({required this.stat});

  @override
  Widget build(BuildContext context) {
    final Color color = stat['color'] as Color;
    return Container(
      width: 130,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(stat['icon'] as IconData, color: color, size: 22),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: stat['value'] as String,
                      style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: ' ${stat['unit']}',
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                stat['label'] as String,
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Feature Section
// ─────────────────────────────────────────────────────────────────────────────
class _FeatureSection extends StatelessWidget {
  final List<Map<String, dynamic>> features;
  final bool isWide;
  final bool isDesktop;
  final double maxWidth;

  const _FeatureSection({
    required this.features,
    required this.isWide,
    required this.isDesktop,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionLabel(tag: 'Features', title: 'Everything you need\nto breathe easy.'),
              const SizedBox(height: 28),
              isDesktop
                  ? Row(
                      children: features
                          .map((f) => Expanded(child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: _FeatureCard(feature: f),
                              )))
                          .toList(),
                    )
                  : Column(
                      children: features
                          .map((f) => Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: _FeatureCard(feature: f, horizontal: isWide),
                              ))
                          .toList(),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final Map<String, dynamic> feature;
  final bool horizontal;
  const _FeatureCard({required this.feature, this.horizontal = false});

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final Color color = widget.feature['color'] as Color;
    final Color bg = widget.feature['bg'] as Color;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: _hovered ? color.withOpacity(0.15) : Colors.black.withOpacity(0.05),
              blurRadius: _hovered ? 24 : 12,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(
            color: _hovered ? color.withOpacity(0.3) : Colors.transparent,
          ),
        ),
        child: widget.horizontal
            ? Row(
                children: [
                  _FeatureIcon(icon: widget.feature['icon'], color: color, bg: bg),
                  const SizedBox(width: 20),
                  Expanded(child: _FeatureText(feature: widget.feature)),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _FeatureIcon(icon: widget.feature['icon'], color: color, bg: bg),
                  const SizedBox(height: 16),
                  _FeatureText(feature: widget.feature),
                ],
              ),
      ),
    );
  }
}

class _FeatureIcon extends StatelessWidget {
  final dynamic icon;
  final Color color;
  final Color bg;
  const _FeatureIcon({required this.icon, required this.color, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Icon(icon as IconData, color: color, size: 26),
    );
  }
}

class _FeatureText extends StatelessWidget {
  final Map<String, dynamic> feature;
  const _FeatureText({required this.feature});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          feature['title'] as String,
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          feature['desc'] as String,
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// AQI Scale Section
// ─────────────────────────────────────────────────────────────────────────────
class _AqiScaleSection extends StatelessWidget {
  final List<Map<String, dynamic>> aqiScale;
  final double maxWidth;

  const _AqiScaleSection({required this.aqiScale, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _SectionLabel(
                tag: 'AQI Guide',
                title: 'Understanding Air Quality Index',
              ),
              const SizedBox(height: 8),
              Text(
                'The AQI tells you how clean or polluted your air is, and any associated health effects.',
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13, height: 1.6),
              ),
              const SizedBox(height: 24),
              // Coloured bar
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Row(
                  children: aqiScale.map((s) {
                    return Expanded(
                      child: Container(
                        height: 10,
                        color: s['color'] as Color,
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: aqiScale.map((s) {
                  final Color c = s['color'] as Color;
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: c.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: c.withOpacity(0.3)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${s['label']}  ${s['range']}',
                          style: GoogleFonts.inter(
                            color: AppColors.textPrimary,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Mukono Spotlight Banner
// ─────────────────────────────────────────────────────────────────────────────
class _MukonoSpotlight extends StatelessWidget {
  final bool isWide;
  final double maxWidth;

  const _MukonoSpotlight({required this.isWide, required this.maxWidth});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0A4A3F), Color(0xFF1D4E89)],
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            padding: EdgeInsets.all(isWide ? 40 : 28),
            child: isWide
                ? Row(
                    children: [
                      Expanded(child: _spotlightText(context)),
                      const SizedBox(width: 32),
                      _spotlightStats(),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _spotlightText(context),
                      const SizedBox(height: 24),
                      _spotlightStats(),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _spotlightText(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '📍  Mukono District',
            style: GoogleFonts.inter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Monitoring air quality\nacross 12 locations',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'From Mukono Main St to Seeta and Namataba — our sensor network keeps you informed, wherever you are.',
          style: GoogleFonts.inter(
            color: Colors.white.withOpacity(0.75),
            fontSize: 13,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _spotlightStats() {
    final items = [
      {'value': '12', 'label': 'Sensors'},
      {'value': '24/7', 'label': 'Uptime'},
      {'value': '5m', 'label': 'Update Rate'},
    ];

    return Wrap(
      spacing: 16,
      runSpacing: 16,
      children: items.map((item) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.12),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Text(
                item['value']!,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                item['label']!,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Bottom CTA
// ─────────────────────────────────────────────────────────────────────────────
class _BottomCta extends StatelessWidget {
  final VoidCallback onLogin;
  final VoidCallback onRegister;
  final VoidCallback onGuest;
  final double maxWidth;

  const _BottomCta({
    required this.onLogin,
    required this.onRegister,
    required this.onGuest,
    required this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 48),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Column(
            children: [
              Text(
                'Ready to breathe smarter?',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: AppColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Join thousands of Mukono residents making informed decisions about their air quality.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: SizedBox(
                      width: 200,
                      child: ElevatedButton(
                        onPressed: onRegister,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text(
                          'Create Free Account',
                          style: GoogleFonts.inter(fontWeight: FontWeight.bold, fontSize: 15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Flexible(
                    child: SizedBox(
                      width: 160,
                      child: OutlinedButton(
                        onPressed: onLogin,
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary, width: 1.5),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: Text(
                          'Sign In',
                          style: GoogleFonts.inter(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: onGuest,
                child: Text(
                  'Continue as Guest  →',
                  style: GoogleFonts.inter(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Shared Section Label
// ─────────────────────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  final String tag;
  final String title;
  const _SectionLabel({required this.tag, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.08),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withOpacity(0.2)),
          ),
          child: Text(
            tag.toUpperCase(),
            style: GoogleFonts.inter(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.4,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
