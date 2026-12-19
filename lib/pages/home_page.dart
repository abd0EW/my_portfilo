import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:abdulrahman/core/widget/floating_menu_button.dart';
import 'package:abdulrahman/pages/widget/floating_top_bar.dart';
import 'package:abdulrahman/pages/widget/splash_doors_overlay.dart';
import 'package:abdulrahman/sections/fotter/fotter.dart';

import '../core/responsive.dart';
import '../core/theme.dart';
import '../sections/about/about_section.dart';
import '../sections/certification/certificates_section.dart';
import '../sections/contact_section.dart';
import '../sections/herosectoin/view/hero_section.dart';
import '../sections/project/projects_section.dart';
import '../widgets/nav_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  static const double _barHeight = 72.0;

  final _scroll = ScrollController();
  final _colKey = GlobalKey();

  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _certsKey = GlobalKey();
  final _contactKey = GlobalKey();

  late final AnimationController _idle = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 14),
  )..repeat();

  late final AnimationController _intro = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  )..forward();

  Offset? _pointer;
  DateTime _lastTouch = DateTime.fromMillisecondsSinceEpoch(0);

  double _dp = 0; // قيمة فتح الأبواب بعد التنعيم (0..1)
  double _h = 800;

  @override
  void initState() {
    super.initState();
    _idle.addListener(_tick);
  }

  @override
  void dispose() {
    _scroll.dispose();
    _idle.dispose();
    _intro.dispose();
    super.dispose();
  }

  void _onPointer(PointerEvent e) {
    _pointer = e.localPosition;
    _lastTouch = DateTime.now();
  }

  void _tick() {
    final s = _scroll.hasClients ? _scroll.offset : 0.0;
    final target = (s / (_h * 0.9)).clamp(0.0, 1.0).toDouble();
    final next = _dp + (target - _dp) * 0.14;
    _dp = (target - next).abs() < 0.0005 ? target : next;
  }

  void _goTo(GlobalKey key) {
    final box = key.currentContext?.findRenderObject();
    final col = _colKey.currentContext?.findRenderObject();
    if (box is! RenderBox || col is! RenderBox || !_scroll.hasClients) return;

    final h = MediaQuery.sizeOf(context).height;
    final dy = box.localToGlobal(Offset.zero, ancestor: col).dy;
    final target = (h + dy - _barHeight)
        .clamp(0.0, _scroll.position.maxScrollExtent)
        .toDouble();

    _scroll.animateTo(
      target,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
    );
  }

  void _goTop() {
    _scroll.animateTo(
      0,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final h = size.height;
    _h = h;
    final isMobile = context.isMobile;

    final links = <NavLink>[
      NavLink('About Me', () => _goTo(_aboutKey)),
      NavLink('Projects', () => _goTo(_projectsKey)),
      NavLink('Certificates', () => _goTo(_certsKey)),
      NavLink('Contact', () => _goTo(_contactKey)),
    ];
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerHover: _onPointer,
        onPointerMove: _onPointer,
        onPointerDown: _onPointer,
        child: Stack(
          children: [
            SingleChildScrollView(
              controller: _scroll,
              child: Column(
                children: [
                  SizedBox(height: h),
                  AnimatedBuilder(
                    animation: _scroll,
                    builder: (context, child) {
                      final s = _scroll.hasClients ? _scroll.offset : 0.0;
                      final k = math.min(s, h);
                      final dp = Curves.easeInOutCubic.transform(
                        (s / (h * 0.9)).clamp(0.0, 1.0).toDouble(),
                      );

                      // يثبّت المحتوى مكانه لحد ما الأبواب تتفتح
                      return Transform.translate(
                        offset: Offset(0, -(h - k)),
                        child: Transform.scale(
                          scale: 1.06 - 0.06 * dp,
                          alignment: Alignment.topCenter,
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      key: _colKey,
                      children: [
                        HeroSection(
                          isAsset: true,
                          photoPath: "assets/images/profile.jpg",
                          onProjects: () => _goTo(_projectsKey),
                          onContact: () => _goTo(_contactKey),
                        ),
                        KeyedSubtree(
                          key: _aboutKey,
                          child: const AboutSection(),
                        ),
                        KeyedSubtree(
                          key: _projectsKey,
                          child: const ProjectsSection(),
                        ),
                        KeyedSubtree(
                          key: _certsKey,
                          child: const CertificatesSection(),
                        ),
                        KeyedSubtree(
                          key: _contactKey,
                          child: const ContactSection(),
                        ),
                        const Footer(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SplashDoorsOverlay(
              scrollController: _scroll,
              idleAnimation: _idle,
              introAnimation: _intro,
              screenSize: size,
              pointer: _pointer,
              lastTouch: _lastTouch,
            ),
            FloatingTopBar(
              scrollController: _scroll,
              idleAnimation: _idle,
              screenHeight: h,
              smoothedDoorProgress: _dp,
              barHeight: _barHeight,
              isMobile: isMobile,
              links: links,
              onLogoTap: _goTop,
              onMenuTap: () {},
            ),
            if (isMobile)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: Center(
                      child: AnimatedBuilder(
                        animation: _scroll,
                        builder: (context, child) {
                          final s = _scroll.hasClients ? _scroll.offset : 0.0;
                          final show = s > h * 0.7;
                          return IgnorePointer(
                            ignoring: !show,
                            child: AnimatedOpacity(
                              opacity: show ? 1 : 0,
                              duration: const Duration(milliseconds: 300),
                              child: child,
                            ),
                          );
                        },
                        child: FloatingMenuButton(
                          items: [
                            FloatingMenuItem(
                              label: 'About Me',
                              onTap: () => _goTo(_aboutKey),
                            ),
                            FloatingMenuItem(
                              label: 'Projects',
                              onTap: () => _goTo(_projectsKey),
                            ),
                            FloatingMenuItem(
                              label: 'Certificates',
                              onTap: () => _goTo(_certsKey),
                            ),
                            FloatingMenuItem(
                              label: 'Contact',
                              onTap: () => _goTo(_contactKey),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
