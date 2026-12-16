import 'package:flutter/material.dart';

class IntroSplash extends StatefulWidget {
  const IntroSplash({
    super.key,
    required this.child,
    this.firstLine = 'Abdulrahman',
    this.secondLine = 'Ramzy',
    this.totalDuration = const Duration(seconds: 5),
  });

  final Widget child;
  final String firstLine;
  final String secondLine;
  final Duration totalDuration;

  @override
  State<IntroSplash> createState() => _IntroSplashState();
}

class _IntroSplashState extends State<IntroSplash>
    with SingleTickerProviderStateMixin {
  static const Color background = Color(0xFF101010);
  static const Color gold = Color(0xFFC5A47E);

  late final AnimationController _controller;

  late final Animation<double> _firstReveal;
  late final Animation<double> _secondReveal;
  late final Animation<Offset> _curtain;

  bool _finished = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.totalDuration.inMilliseconds > 0
          ? widget.totalDuration
          : const Duration(seconds: 5),
    );

    _firstReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.03, 0.32, curve: Curves.easeOutQuart),
    );

    _secondReveal = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.18, 0.48, curve: Curves.easeOutQuart),
    );

    _curtain = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -1),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.80, 1.0, curve: Curves.easeInOutQuart),
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        setState(() => _finished = true);
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Main page
        IgnorePointer(
          ignoring: !_finished,
          child: widget.child,
        ),

        // Splash screen
        if (!_finished)
          Positioned.fill(
            child: SlideTransition(
              position: _curtain,
              child: ColoredBox(
                color: background,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final w = constraints.maxWidth;

                      final firstSize =
                          (w * 0.095).clamp(28.0, 115.0).toDouble();
                      final secondSize =
                          (w * 0.13).clamp(38.0, 150.0).toDouble();

                      return Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: w * 0.06),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _NameReveal(
                                text: widget.firstLine,
                                animation: _firstReveal,
                                fontSize: firstSize,
                                color: Colors.white,
                                letterSpacing: -1.5,
                              ),
                              const SizedBox(height: 4),
                              _NameReveal(
                                text: widget.secondLine,
                                animation: _secondReveal,
                                fontSize: secondSize,
                                color: gold,
                                letterSpacing: 8,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _NameReveal extends StatelessWidget {
  const _NameReveal({
    required this.text,
    required this.animation,
    required this.fontSize,
    required this.color,
    required this.letterSpacing,
  });

  final String text;
  final Animation<double> animation;
  final double fontSize;
  final Color color;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedBuilder(
        animation: animation,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            text,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: color,
              letterSpacing: letterSpacing,
              height: 1.15,
              decoration: TextDecoration.none,
            ),
          ),
        ),
        builder: (context, child) {
          final value = animation.value;

          return FractionalTranslation(
            translation: Offset(0, 1.15 * (1 - value)),
            child: Opacity(
              opacity: (value * 2).clamp(0.0, 1.0).toDouble(),
              child: child,
            ),
          );
        },
      ),
    );
  }
}
