import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_japan_tools/theme/app_colors.dart';
import 'package:path_drawing/path_drawing.dart';

class KanjiStrokeAnimator extends StatefulWidget {
  final String text;
  final double size;
  final Color? color;

  const KanjiStrokeAnimator({
    super.key,
    required this.text,
    this.size = 200,
    this.color,
  });

  @override
  State<KanjiStrokeAnimator> createState() => KanjiStrokeAnimatorState();
}

class KanjiStrokeAnimatorState extends State<KanjiStrokeAnimator>
    with TickerProviderStateMixin {
  final List<List<Path>> _allPaths = [];
  final List<List<AnimationController>> _allControllers = [];

  int _animatingCharacterIndex = 0;
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadAllStrokeData();
  }

  @override
  void didUpdateWidget(KanjiStrokeAnimator oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _loadAllStrokeData();
    }
  }

  @override
  void dispose() {
    _clearControllers();
    super.dispose();
  }

  void _clearControllers() {
    for (var charControllers in _allControllers) {
      for (var c in charControllers) {
        c.dispose();
      }
    }
    _allControllers.clear();
  }

  Future<void> _loadAllStrokeData() async {
    if (!mounted) return;
    setState(() {
      _isLoading = true;
      _error = null;
      _allPaths.clear();
      _clearControllers();
      _animatingCharacterIndex = 0;
    });

    try {
      for (var i = 0; i < widget.text.length; i++) {
        final char = widget.text[i];
        final codePoint = char.runes.first;
        final hexCode = codePoint.toRadixString(16).padLeft(5, '0');

        final url =
            'https://raw.githubusercontent.com/KanjiVG/kanjivg/master/kanji/$hexCode.svg';
        final response = await http.get(Uri.parse(url));

        if (response.statusCode == 200) {
          final paths = _parseSvg(response.body);
          _allPaths.add(paths);
          _allControllers.add(
            List.generate(
              paths.length,
              (index) => AnimationController(
                vsync: this,
                duration: const Duration(milliseconds: 500),
              ),
            ),
          );
        } else {
          _allPaths.add([]);
          _allControllers.add([]);
        }
      }

      if (_allPaths.every((p) => p.isEmpty)) {
        setState(() => _error = "Stroke data not available");
      } else {
        _startSequentialAnimation();
      }
    } catch (e) {
      setState(() => _error = "Error: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<Path> _parseSvg(String svgString) {
    final paths = <Path>[];
    final regExp = RegExp(r'd="([^"]+)"');
    final matches = regExp.allMatches(svgString);

    for (final match in matches) {
      String? d = match.group(1);
      if (d != null) {
        try {
          d = d.replaceAll('\n', ' ').replaceAll('\r', ' ').trim();
          if (d.startsWith(RegExp(r'[Mm]'))) {
            paths.add(parseSvgPathData(d));
          }
        } catch (e) {
          debugPrint("Parse error: $e");
        }
      }
    }
    return paths;
  }

  void _startSequentialAnimation() async {
    for (int i = 0; i < _allPaths.length; i++) {
      if (!mounted) return;
      setState(() => _animatingCharacterIndex = i);

      final controllers = _allControllers[i];
      if (controllers.isEmpty) continue;

      for (var controller in controllers) {
        if (!mounted) return;
        await controller.forward();
        await Future.delayed(const Duration(milliseconds: 50));
      }
      await Future.delayed(const Duration(milliseconds: 300));
    }
  }

  void replay() {
    for (var charControllers in _allControllers) {
      for (var c in charControllers) {
        c.reset();
      }
    }
    _startSequentialAnimation();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(strokeWidth: 2));
    }

    if (_error != null && _allPaths.every((p) => p.isEmpty)) {
      return Center(
        child: Text(
          _error!,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      );
    }

    // Dynamic size calculation: If many characters, make them smaller to fit
    final double itemSize = widget.text.length > 4
        ? (widget.size * 0.5)
        : (widget.text.length > 1 ? widget.size * 0.8 : widget.size);

    return Wrap(
      alignment: WrapAlignment.center,
      runAlignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: List.generate(_allPaths.length, (i) {
        return SizedBox(
          width: itemSize,
          height: itemSize,
          child: CustomPaint(
            painter: _StrokePainter(
              paths: _allPaths[i],
              controllers: _allControllers[i],
              color: widget.color ?? AppColors.text,
              isGhostOnly: i > _animatingCharacterIndex,
            ),
          ),
        );
      }),
    );
  }
}

class _StrokePainter extends CustomPainter {
  final List<Path> paths;
  final List<AnimationController> controllers;
  final Color color;
  final bool isGhostOnly;

  _StrokePainter({
    required this.paths,
    required this.controllers,
    required this.color,
    this.isGhostOnly = false,
  }) : super(repaint: Listenable.merge(controllers));

  @override
  void paint(Canvas canvas, Size size) {
    if (paths.isEmpty) return;

    final scale = size.width / 109;
    canvas.scale(scale);

    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final ghostPaint = Paint()
      ..color = color.withValues(alpha: 0.05)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (var path in paths) {
      canvas.drawPath(path, ghostPaint);
    }

    if (!isGhostOnly) {
      for (int i = 0; i < paths.length; i++) {
        final path = paths[i];
        final controller = controllers[i];

        if (controller.value > 0) {
          final animatedPath = _extractPathUntil(path, controller.value);
          canvas.drawPath(animatedPath, paint);
        }
      }
    }
  }

  Path _extractPathUntil(Path path, double t) {
    final metrics = path.computeMetrics().toList();
    final result = Path();
    for (final metric in metrics) {
      final extract = metric.extractPath(0.0, metric.length * t);
      result.addPath(extract, Offset.zero);
    }
    return result;
  }

  @override
  bool shouldRepaint(covariant _StrokePainter oldDelegate) => true;
}
