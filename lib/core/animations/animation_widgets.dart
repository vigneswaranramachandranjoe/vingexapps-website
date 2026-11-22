import 'dart:async';
import 'package:flutter/material.dart';
import 'app_animations.dart';

/// Reusable FadeIn animation widget supporting duration, delay, curve, and reduced motion.
class FadeIn extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  const FadeIn({
    super.key,
    required this.child,
    this.duration = AppAnimations.slow,
    this.delay = Duration.zero,
    this.curve = AppAnimations.defaultCurve,
  });

  @override
  State<FadeIn> createState() => _FadeInState();
}

class _FadeInState extends State<FadeIn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    if (widget.delay == Duration.zero) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startAnimation();
      });
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _startAnimation();
      });
    }
  }

  void _startAnimation() {
    if (!mounted) return;
    final disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (disableAnimations) {
      _controller.value = 1.0;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}

/// Reusable SlideIn animation widget supporting direction, offset distance, duration, delay, and reduced motion.
class SlideIn extends StatefulWidget {
  final Widget child;
  final SlideDirection direction;
  final double distance;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  const SlideIn({
    super.key,
    required this.child,
    this.direction = SlideDirection.up,
    this.distance = 30.0,
    this.duration = AppAnimations.slow,
    this.delay = Duration.zero,
    this.curve = AppAnimations.defaultCurve,
  });

  @override
  State<SlideIn> createState() => _SlideInState();
}

class _SlideInState extends State<SlideIn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  late Animation<double> _fadeAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    Offset startOffset;
    switch (widget.direction) {
      case SlideDirection.up:
        startOffset = Offset(0, widget.distance / 100);
        break;
      case SlideDirection.down:
        startOffset = Offset(0, -widget.distance / 100);
        break;
      case SlideDirection.left:
        startOffset = Offset(widget.distance / 100, 0);
        break;
      case SlideDirection.right:
        startOffset = Offset(-widget.distance / 100, 0);
        break;
    }

    _offsetAnimation = Tween<Offset>(
      begin: startOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    ));

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    if (widget.delay == Duration.zero) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _startAnimation();
      });
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _startAnimation();
      });
    }
  }

  void _startAnimation() {
    if (!mounted) return;
    final disableAnimations = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (disableAnimations) {
      _controller.value = 1.0;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _offsetAnimation,
        child: widget.child,
      ),
    );
  }
}

/// Reusable HoverScale widget for smooth, subtle scaling on hover.
class HoverScale extends StatefulWidget {
  final Widget child;
  final double scale;
  final Duration duration;
  final Curve curve;
  final MouseCursor cursor;

  const HoverScale({
    super.key,
    required this.child,
    this.scale = 1.025,
    this.duration = AppAnimations.fast,
    this.curve = AppAnimations.defaultCurve,
    this.cursor = SystemMouseCursors.click,
  });

  @override
  State<HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<HoverScale> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.cursor,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? widget.scale : 1.0,
        duration: widget.duration,
        curve: widget.curve,
        child: widget.child,
      ),
    );
  }
}

/// Reusable HoverColor widget for smooth background or border color transitions on hover.
class HoverColor extends StatefulWidget {
  final Widget child;
  final Color normalColor;
  final Color hoverColor;
  final Color? normalBorderColor;
  final Color? hoverBorderColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Duration duration;
  final MouseCursor cursor;

  const HoverColor({
    super.key,
    required this.child,
    required this.normalColor,
    required this.hoverColor,
    this.normalBorderColor,
    this.hoverBorderColor,
    this.borderRadius,
    this.padding,
    this.duration = AppAnimations.fast,
    this.cursor = SystemMouseCursors.click,
  });

  @override
  State<HoverColor> createState() => _HoverColorState();
}

class _HoverColorState extends State<HoverColor> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final borderNormal = widget.normalBorderColor;
    final borderHover = widget.hoverBorderColor ?? borderNormal;

    return MouseRegion(
      cursor: widget.cursor,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: widget.duration,
        curve: AppAnimations.defaultCurve,
        padding: widget.padding,
        decoration: BoxDecoration(
          color: _isHovered ? widget.hoverColor : widget.normalColor,
          borderRadius: widget.borderRadius,
          border: (borderNormal != null || borderHover != null)
              ? Border.all(
                  color: _isHovered ? borderHover! : borderNormal!,
                  width: 1,
                )
              : null,
        ),
        child: widget.child,
      ),
    );
  }
}
