import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// One entry inside the floating menu.
class FloatingMenuItem {
  const FloatingMenuItem({
    required this.label,
    required this.onTap,
    this.icon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? icon;
}

/// A small circle labelled "Menu" that expands (animated) into a compact
/// panel listing all sections. Meant to sit at the bottom-center of the
/// screen on mobile only.
class FloatingMenuButton extends StatefulWidget {
  const FloatingMenuButton({
    super.key,
    required this.items,
    this.label = 'Menu',
    this.accent = const Color(0xFFC9A96A),
    this.background = const Color(0xFF141414),
    this.panelWidth = 240,
  });

  final List<FloatingMenuItem> items;
  final String label;
  final Color accent;
  final Color background;
  final double panelWidth;

  @override
  State<FloatingMenuButton> createState() => _FloatingMenuButtonState();
}

class _FloatingMenuButtonState extends State<FloatingMenuButton>
    with SingleTickerProviderStateMixin {
  static const double _circle = 68;
  static const double _itemHeight = 52;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    reverseDuration: const Duration(milliseconds: 300),
  );
  late final Animation<double> _t = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeInCubic,
  );

  bool _open = false;

  double get _openHeight => widget.items.length * _itemHeight + 16 + 48;

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _controller.forward() : _controller.reverse();
  }

  void _select(FloatingMenuItem item) {
    _toggle();
    // Let the panel start closing, then navigate.
    Future.delayed(const Duration(milliseconds: 180), item.onTap);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _t.value.clamp(0.0, 1.2).toDouble();
        final linear = _controller.value;
        final width = lerpDouble(_circle, widget.panelWidth, t)!;
        final height = lerpDouble(_circle, _openHeight, t)!;
        final radius = lerpDouble(_circle / 2, 28, linear)!;

        final closedOpacity = (1 - linear * 3).clamp(0.0, 1.0).toDouble();
        final openOpacity = ((linear - 0.45) * 2).clamp(0.0, 1.0).toDouble();

        return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: widget.background,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: widget.accent.withAlpha(140), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: widget.accent.withAlpha(60),
                blurRadius: 24,
                spreadRadius: 1,
              ),
              const BoxShadow(
                color: Color(0x88000000),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: Stack(
              alignment: Alignment.center,
              children: [
                IgnorePointer(
                  ignoring: _open,
                  child: Opacity(
                    opacity: closedOpacity,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _toggle,
                        child: SizedBox.expand(
                          child: Center(
                            child: Text(
                              widget.label,
                              style: TextStyle(
                                color: widget.accent,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                // Open state: the list of sections.
                IgnorePointer(
                  ignoring: !_open,
                  child: Opacity(
                    opacity: openOpacity,
                    child: OverflowBox(
                      alignment: Alignment.topCenter,
                      minHeight: _openHeight,
                      maxHeight: _openHeight,
                      minWidth: widget.panelWidth,
                      maxWidth: widget.panelWidth,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Column(
                          children: [
                            for (final item in widget.items)
                              SizedBox(
                                height: _itemHeight,
                                width: double.infinity,
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () => _select(item),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 24),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          if (item.icon != null) ...[
                                            Icon(item.icon,
                                                size: 18, color: widget.accent),
                                            const SizedBox(width: 10),
                                          ],
                                          Text(
                                            item.label,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            SizedBox(
                              height: 48,
                              child: IconButton(
                                onPressed: _toggle,
                                icon: Icon(Icons.close_rounded,
                                    color: widget.accent),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
