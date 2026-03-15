import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PinchToZoom extends StatefulWidget {
  final Widget child;
  final VoidCallback? onDoubleTap;

  const PinchToZoom({super.key, required this.child, this.onDoubleTap});

  @override
  State<PinchToZoom> createState() => _PinchToZoomState();
}

class _PinchToZoomState extends State<PinchToZoom>
    with SingleTickerProviderStateMixin {
  // ── Live transform ────────────────────────────────────────────────────────
  double _scale = 1.0;
  Offset _offset = Offset.zero;

  // Snapshotted once at gesture start
  double _scaleAtGestureStart = 1.0;
  Offset _startFocalPoint = Offset.zero;
  double _initialSpread = 120.0;

  bool _isZooming = false;

  // ── Snap-back animation ───────────────────────────────────────────────────
  late AnimationController _snapController;
  late Animation<double> _scaleAnim;
  late Animation<Offset> _offsetAnim;

  // ── Overlay ───────────────────────────────────────────────────────────────
  OverlayEntry? _overlayEntry;
  final GlobalKey _childKey = GlobalKey();
  Offset _widgetOrigin = Offset.zero;
  Size _widgetSize = Size.zero;

  // Spreading fingers ~55px → scale 2.0. Feels instant.
  static const double _spreadPerPixel = 0.018;
  static const double _maxScale = 8.0;

  @override
  void initState() {
    super.initState();
    _snapController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    )..addListener(_onSnapTick);
  }

  @override
  void dispose() {
    _removeOverlay();
    _snapController.dispose();
    super.dispose();
  }

  void _onSnapTick() {
    _scale = _scaleAnim.value;
    _offset = _offsetAnim.value;
    _overlayEntry?.markNeedsBuild();
  }

  void _removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void _showOverlay() {
    _removeOverlay();
    final ctx = _childKey.currentContext;
    if (ctx == null) return;
    final box = ctx.findRenderObject() as RenderBox?;
    if (box == null) return;
    _widgetSize = box.size;
    _widgetOrigin = box.localToGlobal(Offset.zero);

    _overlayEntry = OverlayEntry(
      builder: (_) => _ZoomOverlay(
        origin: _widgetOrigin,
        size: _widgetSize,
        scale: _scale,
        translation: _offset,
        child: widget.child,
      ),
    );
    Overlay.of(ctx).insert(_overlayEntry!);
  }

  // ── Gesture handlers ──────────────────────────────────────────────────────

  void _handleScaleStart(ScaleStartDetails details) {
    // Only activate zoom for 2+ finger gestures
    if (details.pointerCount < 2) return;

    _snapController.stop();
    _scaleAtGestureStart = _scale;
    _startFocalPoint = details.focalPoint;
    _initialSpread = (_widgetSize.width > 0 ? _widgetSize.width / 3 : 120.0);

    if (!_isZooming) {
      _isZooming = true;
      _showOverlay();
      HapticFeedback.mediumImpact();
      setState(() {});
    }
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    if (!_isZooming || details.pointerCount < 2) return;

    // Spread-based scale: instant and proportional to actual finger movement
    final spreadIncrease = (details.scale - 1.0) * _initialSpread;
    final newScale = (_scaleAtGestureStart + spreadIncrease * _spreadPerPixel)
        .clamp(1.0, _maxScale);

    // Focal-point–anchored translation
    final widgetCenter =
        _widgetOrigin + Offset(_widgetSize.width / 2, _widgetSize.height / 2);
    final focalLocal = _startFocalPoint - widgetCenter;
    final scaleFactor =
        newScale / _scaleAtGestureStart.clamp(0.001, double.infinity);
    final focalDelta = details.focalPoint - _startFocalPoint;
    final newOffset = focalDelta + focalLocal * (1.0 - scaleFactor);

    _scale = newScale;
    _offset = newOffset;
    _overlayEntry?.markNeedsBuild();
  }

  void _handleScaleEnd(ScaleEndDetails details) {
    // If only 1 finger was involved this was a pan/tap — ignore
    if (!_isZooming) return;

    _scaleAnim = Tween<double>(begin: _scale, end: 1.0).animate(
      CurvedAnimation(parent: _snapController, curve: Curves.easeOutCubic),
    );
    _offsetAnim = Tween<Offset>(begin: _offset, end: Offset.zero).animate(
      CurvedAnimation(parent: _snapController, curve: Curves.easeOutCubic),
    );

    _snapController.forward(from: 0.0).then((_) {
      _isZooming = false;
      _removeOverlay();
      if (mounted) {
        setState(() {
          _scale = 1.0;
          _offset = Offset.zero;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RawGestureDetector(
      key: _childKey,
      behavior: HitTestBehavior.translucent,
      gestures: {
        _TwoFingerScaleRecognizer:
            GestureRecognizerFactoryWithHandlers<_TwoFingerScaleRecognizer>(
              () => _TwoFingerScaleRecognizer(),
              (r) {
                r
                  ..onStart = _handleScaleStart
                  ..onUpdate = _handleScaleUpdate
                  ..onEnd = _handleScaleEnd;
              },
            ),
        // DoubleTap lives here so it shares the same RawGestureDetector
        // and doesn't get swallowed by parent GestureDetectors
        DoubleTapGestureRecognizer:
            GestureRecognizerFactoryWithHandlers<DoubleTapGestureRecognizer>(
              () => DoubleTapGestureRecognizer(),
              (r) => r.onDoubleTap = widget.onDoubleTap,
            ),
      },
      child: Opacity(opacity: _isZooming ? 0.0 : 1.0, child: widget.child),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Key design:
//  • Only accepts (wins arena) when 2+ pointers are active.
//  • With 1 pointer it calls super.rejectGesture so taps & double-taps
//    propagate normally to DoubleTapGestureRecognizer and parent detectors.
//  • With 2+ pointers it overrides rejectGesture→acceptGesture so PageView
//    cannot steal the pinch gesture.
// ─────────────────────────────────────────────────────────────────────────────
class _TwoFingerScaleRecognizer extends ScaleGestureRecognizer {
  int _pointerCount = 0;

  @override
  void addAllowedPointer(PointerDownEvent event) {
    _pointerCount++;
    super.addAllowedPointer(event);
    if (_pointerCount >= 2) {
      // Win immediately — beat PageView's drag recognizer
      resolve(GestureDisposition.accepted);
    }
  }

  @override
  void didStopTrackingLastPointer(int timestamp) {
    _pointerCount = 0;
    super.didStopTrackingLastPointer(timestamp);
  }

  @override
  void rejectGesture(int pointer) {
    if (_pointerCount >= 2) {
      // 2-finger gesture: refuse rejection so PageView can't steal it
      acceptGesture(pointer);
    } else {
      // 1-finger gesture: let it go so taps/double-taps work normally
      super.rejectGesture(pointer);
    }
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Overlay that renders the zoomed widget above all other content
// ─────────────────────────────────────────────────────────────────────────────
class _ZoomOverlay extends StatelessWidget {
  final Offset origin;
  final Size size;
  final double scale;
  final Offset translation;
  final Widget child;

  const _ZoomOverlay({
    required this.origin,
    required this.size,
    required this.scale,
    required this.translation,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final dim = ((scale - 1.0) / 4.0).clamp(0.0, 0.85);
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: ColoredBox(color: Colors.black.withOpacity(dim)),
            ),
          ),
          Positioned(
            left: origin.dx + translation.dx,
            top: origin.dy + translation.dy,
            width: size.width,
            height: size.height,
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.center,
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
