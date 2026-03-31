import 'dart:ui';
import 'package:flutter/material.dart';

/// 14 تأثير قابلة للتركيب بأي ترتيب
enum AnimationType {
  slide, // إزاحة نسبية (fractional)
  position, // إزاحة بوحدات بكسل
  fade, // شفافية
  scale, // تكبير/تصغير
  zoom, // Scale + Fade معاً
  rotate, // دوران 2D
  flip, // قلب 3D
  size, // تمدد/انكماش
  align, // تحريك بين Alignments
  color, // تغيير لون
  decoration, // أي Decoration (Borders, Radius…)
  shake, // اهتزاز
  bounce, // ارتداد
  blur, // Blur
}

class AnimationEffect {
  final AnimationType type;
  final Curve? curve;

  // slide
  final Offset? slideBegin;
  final Offset? slideEnd;

  // position
  final Offset? positionBegin;
  final Offset? positionEnd;

  // fade
  final double? opacityBegin;
  final double? opacityEnd;

  // scale / zoom
  final double? scaleBegin;
  final double? scaleEnd;

  // rotate
  final double? rotateBeginTurns;
  final double? rotateEndTurns;

  // flip
  final double? flipBeginRadians;
  final double? flipEndRadians;
  final Axis? flipAxis;

  // size
  final Axis? sizeAxis;
  final double? sizeBegin;
  final double? sizeEnd;
  final double? sizeAxisAlignment;

  // align
  final Alignment? alignBegin;
  final Alignment? alignEnd;

  // color / decoration
  final Color? colorBegin;
  final Color? colorEnd;
  final Decoration? decorationBegin;
  final Decoration? decorationEnd;

  // shake
  final double? shakeAmplitude;
  final int? shakeBounces;

  // bounce
  final double? bounceScaleBegin;
  final double? bounceScaleEnd;

  // blur
  final double? blurSigmaBegin;
  final double? blurSigmaEnd;

  /// الـ constructor الأساسي
  const AnimationEffect({
    required this.type,
    this.curve,
    this.slideBegin,
    this.slideEnd,
    this.positionBegin,
    this.positionEnd,
    this.opacityBegin,
    this.opacityEnd,
    this.scaleBegin,
    this.scaleEnd,
    this.rotateBeginTurns,
    this.rotateEndTurns,
    this.flipBeginRadians,
    this.flipEndRadians,
    this.flipAxis,
    this.sizeAxis,
    this.sizeBegin,
    this.sizeEnd,
    this.sizeAxisAlignment,
    this.alignBegin,
    this.alignEnd,
    this.colorBegin,
    this.colorEnd,
    this.decorationBegin,
    this.decorationEnd,
    this.shakeAmplitude,
    this.shakeBounces,
    this.bounceScaleBegin,
    this.bounceScaleEnd,
    this.blurSigmaBegin,
    this.blurSigmaEnd,
  });

  /// ⬇️ const redirect constructors

  const AnimationEffect.fade({double begin = 0, double end = 1, Curve? curve})
    : this(
        type: AnimationType.fade,
        opacityBegin: begin,
        opacityEnd: end,
        curve: curve,
      );

  const AnimationEffect.slide({
    Offset begin = const Offset(0, 1),
    Offset end = Offset.zero,
    Curve? curve,
  }) : this(
         type: AnimationType.slide,
         slideBegin: begin,
         slideEnd: end,
         curve: curve,
       );

  const AnimationEffect.scale({double begin = .8, double end = 1, Curve? curve})
    : this(
        type: AnimationType.scale,
        scaleBegin: begin,
        scaleEnd: end,
        curve: curve,
      );

  const AnimationEffect.zoom({double begin = .8, double end = 1, Curve? curve})
    : this(
        type: AnimationType.zoom,
        scaleBegin: begin,
        scaleEnd: end,
        curve: curve,
      );

  const AnimationEffect.rotate({
    double beginTurns = 0,
    double endTurns = 1,
    Curve? curve,
  }) : this(
         type: AnimationType.rotate,
         rotateBeginTurns: beginTurns,
         rotateEndTurns: endTurns,
         curve: curve,
       );

  const AnimationEffect.flipY({
    double beginRad = -1.0,
    double endRad = 0.0,
    Curve? curve,
  }) : this(
         type: AnimationType.flip,
         flipAxis: Axis.vertical,
         flipBeginRadians: beginRad,
         flipEndRadians: endRad,
         curve: curve,
       );

  const AnimationEffect.blur({double begin = 5, double end = 0, Curve? curve})
    : this(
        type: AnimationType.blur,
        blurSigmaBegin: begin,
        blurSigmaEnd: end,
        curve: curve,
      );
}

/// ويدجت مرنة لتركيب وتأليف التأثيرات بأي ترتيب
class CustomAnimatedWidget extends StatefulWidget {
  final Widget child;

  /// تأثيرات مركبة بأي ترتيب – الترتيب هنا مهم (الأول يلف التاني…)
  final List<AnimationEffect> effects;

  /// مدة الحركة الكاملة
  final Duration duration;

  /// تأخير مُطلق (لو استعملت index/interval هيتعمل stagger)
  final Duration delay;

  /// للـ Staggering: يساوي index * interval
  final int? index;
  final Duration interval;

  /// Curve افتراضي عام (يمكن override داخل كل Effect.curve)
  final Curve curve;

  const CustomAnimatedWidget({
    super.key,
    required this.child,
    // this.effects = [],
    this.effects = const [
      AnimationEffect(
        type: AnimationType.position,
        positionBegin: Offset(0, 24),
        positionEnd: Offset.zero,
      ),
      AnimationEffect.zoom(begin: 0.9, end: 1.0),
    ], // default لازم يبقى const
    this.duration = const Duration(milliseconds: 800),
    this.delay = Duration.zero,
    this.index,
    this.interval = const Duration(milliseconds: 100),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<CustomAnimatedWidget> createState() => _CustomAnimatedWidgetState();
}

class _CustomAnimatedWidgetState extends State<CustomAnimatedWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  // Core animations (يتم ضبطها ديناميكياً حسب الـ effects)
  late Animation<double> _opacity;
  late Animation<double> _scale;
  late Animation<double> _rotateTurns;
  late Animation<double> _flipRadians;
  late Animation<double> _sizeFactor;
  late Animation<Alignment> _alignment;
  late Animation<Offset> _slideOffset; // fractional
  late Animation<Offset> _positionOffset; // pixels
  late Animation<double> _blurSigma;
  late Animation<double> _shakeX; // pixels
  late Animation<double> _bounceScale; // scale

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    // Default “base” animations (سيتم استبدالها عند وجود Config)
    final base = CurvedAnimation(parent: _controller, curve: widget.curve);

    _opacity = Tween<double>(begin: 1, end: 1).animate(base);
    _scale = Tween<double>(begin: 1, end: 1).animate(base);
    _rotateTurns = Tween<double>(begin: 0, end: 0).animate(base);
    _flipRadians = Tween<double>(begin: 0, end: 0).animate(base);
    _sizeFactor = Tween<double>(begin: 1, end: 1).animate(base);
    _alignment = AlignmentTween(
      begin: Alignment.center,
      end: Alignment.center,
    ).animate(base);
    _slideOffset = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(base);
    _positionOffset = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(base);
    _blurSigma = Tween<double>(begin: 0, end: 0).animate(base);
    _shakeX = Tween<double>(begin: 0, end: 0).animate(base);
    _bounceScale = Tween<double>(begin: 1, end: 1).animate(base);
    // late List<AnimationEffect> effects;
    // effects =
    //     widget.effects.isNotEmpty
    //         ? widget.effects
    //         : // default هنا 👌
    //         [
    //           const AnimationEffect(
    //             type: AnimationType.position,
    //             positionBegin: Offset(0, 24),
    //             positionEnd: Offset.zero,
    //           ),
    //           AnimationEffect.zoom(begin: 0.9, end: 1.0),
    //         ];

    // Build animations per effect (honor per-effect curve if provided)
    for (final e in widget.effects) {
      final curved = CurvedAnimation(
        parent: _controller,
        curve: e.curve ?? widget.curve,
      );

      switch (e.type) {
        case AnimationType.fade:
          _opacity = Tween<double>(
            begin: e.opacityBegin ?? 0,
            end: e.opacityEnd ?? 1,
          ).animate(curved);
          break;

        case AnimationType.scale:
          _scale = Tween<double>(
            begin: e.scaleBegin ?? .8,
            end: e.scaleEnd ?? 1,
          ).animate(curved);
          break;

        case AnimationType.zoom:
          _scale = Tween<double>(
            begin: e.scaleBegin ?? .85,
            end: e.scaleEnd ?? 1,
          ).animate(curved);
          _opacity = Tween<double>(begin: 0, end: 1).animate(curved);
          break;

        case AnimationType.rotate:
          _rotateTurns = Tween<double>(
            begin: e.rotateBeginTurns ?? 0,
            end: e.rotateEndTurns ?? 1,
          ).animate(curved);
          break;

        case AnimationType.flip:
          _flipRadians = Tween<double>(
            begin: e.flipBeginRadians ?? -1.0,
            end: e.flipEndRadians ?? 0.0,
          ).animate(curved);
          // axis via e.flipAxis in build
          break;

        case AnimationType.slide:
          _slideOffset = Tween<Offset>(
            begin: e.slideBegin ?? const Offset(0, 1),
            end: e.slideEnd ?? Offset.zero,
          ).animate(curved);
          break;

        case AnimationType.position:
          _positionOffset = Tween<Offset>(
            begin: e.positionBegin ?? const Offset(0, 30),
            end: e.positionEnd ?? Offset.zero,
          ).animate(curved);
          break;

        case AnimationType.size:
          _sizeFactor = Tween<double>(
            begin: (e.sizeBegin ?? 0),
            end: (e.sizeEnd ?? 1),
          ).animate(curved);
          break;

        case AnimationType.align:
          _alignment = AlignmentTween(
            begin: e.alignBegin ?? Alignment.center,
            end: e.alignEnd ?? Alignment.center,
          ).animate(curved);
          break;

        case AnimationType.color:
          // سنضيفه في build عبر DecoratedBoxTransition مع BoxDecoration(color: ...)
          // (نحتاج الـ tween هناك لأن DecoratedBoxTransition يستقبل Animation<Decoration>)
          break;

        case AnimationType.decoration:
          // مثل color لكن بديكور كامل — سنولده في build
          break;

        case AnimationType.shake:
          final amp = e.shakeAmplitude ?? 8;
          final times = (e.shakeBounces ?? 4).clamp(1, 12);
          // TweenSequence لاهتزاز سريع يمين/يسار
          final items = <TweenSequenceItem<double>>[];
          for (var i = 0; i < times; i++) {
            final t = (times - i) / times; // تخفيض السعة تدريجياً
            items.add(
              TweenSequenceItem(
                tween: Tween<double>(
                  begin: i.isEven ? 0 : amp * t,
                  end: i.isEven ? -amp * t : 0,
                ).chain(CurveTween(curve: Curves.easeInOut)),
                weight: 1,
              ),
            );
          }
          _shakeX = TweenSequence(items).animate(curved);
          break;

        case AnimationType.bounce:
          _bounceScale =
              Tween<double>(
                begin: e.bounceScaleBegin ?? 0.8,
                end: e.bounceScaleEnd ?? 1.0,
              ).animate(
                CurvedAnimation(
                  parent: _controller,
                  curve: e.curve ?? Curves.elasticOut,
                ),
              );
          break;

        case AnimationType.blur:
          _blurSigma = Tween<double>(
            begin: e.blurSigmaBegin ?? 6,
            end: e.blurSigmaEnd ?? 0,
          ).animate(curved);
          break;
      }
    }

    // Stagger: index * interval له أسبقية على delay المطلق
    final startDelay = widget.index != null
        ? widget.interval * widget.index!
        : widget.delay;
    Future.delayed(startDelay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // تطبيق flip 3D بماتريكس
  Widget _applyFlip(Widget child, double radians, Axis axis) {
    final m = Matrix4.identity()
      ..setEntry(3, 2, 0.001) // perspective
      ..rotateY(axis == Axis.vertical ? radians : 0)
      ..rotateX(axis == Axis.horizontal ? radians : 0);
    return Transform(alignment: Alignment.center, transform: m, child: child);
  }

  @override
  Widget build(BuildContext context) {
    // هنركّب التأثيرات بالترتيب اللي المستخدم مرّرها
    Widget current = widget.child;

    // نحتاج AnimatedBuilder لبعض التأثيرات (position/blur/flip/shake/color/decoration)
    for (final e in widget.effects) {
      switch (e.type) {
        case AnimationType.fade:
          current = FadeTransition(opacity: _opacity, child: current);
          break;

        case AnimationType.scale:
          current = ScaleTransition(scale: _scale, child: current);
          break;

        case AnimationType.zoom:
          current = FadeTransition(
            opacity: _opacity,
            child: ScaleTransition(scale: _scale, child: current),
          );
          break;

        case AnimationType.rotate:
          current = RotationTransition(turns: _rotateTurns, child: current);
          break;

        case AnimationType.flip:
          current = AnimatedBuilder(
            animation: _flipRadians,
            builder: (_, child) => _applyFlip(
              child!,
              _flipRadians.value,
              e.flipAxis ?? Axis.vertical,
            ),
            child: current,
          );
          break;

        case AnimationType.slide:
          current = SlideTransition(position: _slideOffset, child: current);
          break;

        case AnimationType.position:
          current = AnimatedBuilder(
            animation: _positionOffset,
            builder: (_, child) => Transform.translate(
              offset: _positionOffset.value,
              child: child,
            ),
            child: current,
          );
          break;

        case AnimationType.size:
          current = SizeTransition(
            sizeFactor: _sizeFactor,
            axis: e.sizeAxis ?? Axis.vertical,
            axisAlignment: e.sizeAxisAlignment ?? 0.0,
            child: current,
          );
          break;

        case AnimationType.align:
          current = AlignTransition(alignment: _alignment, child: current);
          break;

        case AnimationType.color:
          final decTween = DecorationTween(
            begin: BoxDecoration(color: e.colorBegin ?? Colors.transparent),
            end: BoxDecoration(color: e.colorEnd ?? Colors.transparent),
          );
          current = DecoratedBoxTransition(
            decoration: decTween.animate(
              CurvedAnimation(
                parent: _controller,
                curve: e.curve ?? widget.curve,
              ),
            ),
            child: current,
          );
          break;

        case AnimationType.decoration:
          final decTween = DecorationTween(
            begin: e.decorationBegin ?? const BoxDecoration(),
            end: e.decorationEnd ?? const BoxDecoration(),
          );
          current = DecoratedBoxTransition(
            decoration: decTween.animate(
              CurvedAnimation(
                parent: _controller,
                curve: e.curve ?? widget.curve,
              ),
            ),
            child: current,
          );
          break;

        case AnimationType.shake:
          current = AnimatedBuilder(
            animation: _shakeX,
            builder: (_, child) => Transform.translate(
              offset: Offset(_shakeX.value, 0),
              child: child,
            ),
            child: current,
          );
          break;

        case AnimationType.bounce:
          current = ScaleTransition(scale: _bounceScale, child: current);
          break;

        case AnimationType.blur:
          current = AnimatedBuilder(
            animation: _blurSigma,
            builder: (_, child) => ImageFiltered(
              imageFilter: ImageFilter.blur(
                sigmaX: _blurSigma.value,
                sigmaY: _blurSigma.value,
              ),
              child: child,
            ),
            child: current,
          );
          break;
      }
    }

    return current;
  }
}
