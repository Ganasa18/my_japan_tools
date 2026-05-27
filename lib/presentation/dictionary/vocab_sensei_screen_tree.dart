part of 'vocab_sensei_screen.dart';

// ── Color helpers (matching SVG design) ──────────────────────────────────────

Color _bushouBgColor(String key) => switch (key) {
      'teal' => const Color(0xFF085041),
      'green' => const Color(0xFF27500A),
      'amber' => const Color(0xFF633806),
      'blue' => const Color(0xFF0C447C),
      'maroon' => const Color(0xFF72243E),
      'purple' => const Color(0xFF3C1480),
      _ => const Color(0xFF444441),
    };

Color _bushouBorderColor(String key) => switch (key) {
      'teal' => const Color(0xFF5DCAA5),
      'green' => const Color(0xFF97C459),
      'amber' => const Color(0xFFEF9F27),
      'blue' => const Color(0xFF85B7EB),
      'maroon' => const Color(0xFFED93B1),
      'purple' => const Color(0xFF9B7AE0),
      _ => const Color(0xFFB4B2A9),
    };

Color _bushouTextColor(String key) => switch (key) {
      'teal' => const Color(0xFF9FE1CB),
      'green' => const Color(0xFFC0DD97),
      'amber' => const Color(0xFFFAC775),
      'blue' => const Color(0xFFB5D4F4),
      'maroon' => const Color(0xFFF4C0D1),
      'purple' => const Color(0xFFCEBBF0),
      _ => const Color(0xFFDDDDDD),
    };

// ── Root card widget ─────────────────────────────────────────────────────────

class _KanjiFamilyTreeCard extends StatelessWidget {
  final List<String> kanjis;
  final Map<String, VocabSenseiExplanation?> kanjiExplanations;
  final String selectedKanji;
  final _KanjiTreeData legacyTreeData;

  const _KanjiFamilyTreeCard({
    required this.kanjis,
    required this.kanjiExplanations,
    required this.selectedKanji,
    required this.legacyTreeData,
  });

  @override
  Widget build(BuildContext context) {
    final items = <_BushouTreeItem>[];
    for (int i = 0; i < kanjis.length; i++) {
      final k = kanjis[i];
      final exp = kanjiExplanations[k];
      if (exp?.bushouComponents != null && exp!.bushouComponents!.isNotEmpty) {
        items.add(
          _BushouTreeItem(
            kanji: k,
            reading: exp.bushouTreeReading ?? '',
            isSecond: i > 0,
            components: exp.bushouComponents!
                .map(
                  (c) => _BushouComponent(
                    char: c.char,
                    label: c.label,
                    desc: c.desc,
                    colorKey: c.colorKey,
                    subNodes: c.subNodes
                        .map((s) => _BushouSubNode(char: s.char, text: s.text))
                        .toList(),
                  ),
                )
                .toList(),
          ),
        );
      }
    }

    if (items.isNotEmpty) {
      return _BushouTreeCard(items: items);
    }
    return _LegacyTreeCard(kanji: selectedKanji, treeData: legacyTreeData);
  }
}

class _BushouTreeItem {
  final String kanji;
  final String reading;
  final bool isSecond;
  final List<_BushouComponent> components;
  const _BushouTreeItem({
    required this.kanji,
    required this.reading,
    required this.isSecond,
    required this.components,
  });
}

// ── Bushou tree card (compact preview + tap to fullscreen) ───────────────────

class _BushouTreeCard extends StatelessWidget {
  final List<_BushouTreeItem> items;
  const _BushouTreeCard({required this.items});

  void _openFullscreen(BuildContext context) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        opaque: false,
        pageBuilder: (_, __, ___) => _BushouTreeFullscreenPage(items: items),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 220),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final legendComponents = <_BushouComponent>[];
    final seenKeys = <String>{};
    for (final item in items) {
      for (final c in item.components) {
        if (seenKeys.add(c.colorKey)) legendComponents.add(c);
      }
    }

    return GestureDetector(
      onTap: () => _openFullscreen(context),
      child: AppCard(
        padding: EdgeInsets.fromLTRB(16.w, 24.h, 16.w, 16.h),
        color: const Color(0xFF131924),
        borderRadius: 18,
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (int i = 0; i < items.length; i++) ...[
              if (i > 0) ...[
                SizedBox(height: 16.h),
                _dividerKanjiKedua(),
                SizedBox(height: 12.h),
              ],
              _BushouTreeLayout(item: items[i], compact: true),
            ],
            SizedBox(height: 16.h),
            _BushouLegend(legendComponents: legendComponents),
            SizedBox(height: 12.h),
            // Tap hint
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.zoom_out_map_rounded,
                    size: 22.sp,
                    color: Colors.white.withValues(alpha: 0.3),
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    'Tap untuk lihat pohon lengkap',
                    style: Style().latin(
                      fontSize: 20.sp,
                      color: Colors.white.withValues(alpha: 0.3),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dividerKanjiKedua() {
    return Row(
      children: [
        Expanded(
          child: Divider(
            color: Colors.white.withValues(alpha: 0.15),
            thickness: 0.5,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: Text(
            '— kanji kedua —',
            style: Style().latin(
              fontSize: 19.sp,
              color: Colors.white.withValues(alpha: 0.45),
            ),
          ),
        ),
        Expanded(
          child: Divider(
            color: Colors.white.withValues(alpha: 0.15),
            thickness: 0.5,
          ),
        ),
      ],
    );
  }
}

// ── Fullscreen interactive page ───────────────────────────────────────────────

class _BushouTreeFullscreenPage extends StatefulWidget {
  final List<_BushouTreeItem> items;
  const _BushouTreeFullscreenPage({required this.items});

  @override
  State<_BushouTreeFullscreenPage> createState() =>
      _BushouTreeFullscreenPageState();
}

class _BushouTreeFullscreenPageState
    extends State<_BushouTreeFullscreenPage> {
  final _controller = TransformationController();

  int _totalLeaves() => widget.items.fold<int>(
        0,
        (s, item) =>
            s +
            item.components.fold<int>(0, (s, c) => s + c.subNodes.length),
      );

  // Fixed logical-pixel leaf width for fullscreen rendering
  static const double _leafPx = 200.0;

  double get _treeWidth =>
      (_totalLeaves() * _leafPx).clamp(520.0, double.infinity);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_fitToScreen);
  }

  void _fitToScreen(_) {
    if (!mounted) return;
    final screenW = MediaQuery.of(context).size.width;
    final padding = 40.0;
    final available = screenW - padding;
    if (_treeWidth > available) {
      final scale = available / _treeWidth;
      _controller.value = Matrix4.identity()..scale(scale, scale);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final legendComponents = <_BushouComponent>[];
    final seenKeys = <String>{};
    for (final item in widget.items) {
      for (final c in item.components) {
        if (seenKeys.add(c.colorKey)) legendComponents.add(c);
      }
    }

    return Scaffold(
      backgroundColor: const Color(0xFF080C13),
      appBar: AppBar(
        backgroundColor: const Color(0xFF080C13),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Pohon Radikal & Bushou',
          style: Style().latin(
            fontSize: 28.sp,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Icon(
              Icons.pinch_rounded,
              color: Colors.white.withValues(alpha: 0.35),
              size: 28.sp,
            ),
          ),
        ],
      ),
      body: InteractiveViewer(
        transformationController: _controller,
        constrained: false,
        minScale: 0.15,
        maxScale: 6.0,
        boundaryMargin: EdgeInsets.all(60.w),
        child: Padding(
          padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 40.h),
          child: SizedBox(
            width: _treeWidth,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (int i = 0; i < widget.items.length; i++) ...[
                  if (i > 0) ...[
                    SizedBox(height: 32.h),
                    Row(
                      children: [
                        Expanded(
                          child: Divider(
                            color: Colors.white.withValues(alpha: 0.2),
                            thickness: 0.5,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Text(
                            '— kanji kedua —',
                            style: Style().latin(
                              fontSize: 22.sp,
                              color: Colors.white.withValues(alpha: 0.45),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Divider(
                            color: Colors.white.withValues(alpha: 0.2),
                            thickness: 0.5,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 28.h),
                  ],
                  // Pass explicit width so LayoutBuilder gets correct value
                  SizedBox(
                    width: _treeWidth,
                    child: _BushouTreeLayout(
                      item: widget.items[i],
                      compact: false,
                    ),
                  ),
                ],
                SizedBox(height: 28.h),
                _BushouLegend(legendComponents: legendComponents),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Tree layout ───────────────────────────────────────────────────────────────

class _BushouTreeLayout extends StatelessWidget {
  final _BushouTreeItem item;
  final bool compact;

  const _BushouTreeLayout({required this.item, this.compact = true});

  @override
  Widget build(BuildContext context) {
    final comps = item.components;
    final int totalLeaves = comps.fold<int>(0, (s, c) => s + c.subNodes.length);
    if (totalLeaves == 0) return const SizedBox.shrink();

    return LayoutBuilder(
      builder: (context, constraints) {
        final double W = constraints.maxWidth;
        final double leafW = W / totalLeaves;

        // Sizes differ between compact (card) and full (fullscreen)
        final double mainH = compact ? 90.h : 115.h;
        final double compH = compact ? 100.h : 130.h;
        final double subH = compact ? 86.h : 120.h;
        final double gap = compact ? 86.h : 100.h;

        final double compTop = mainH + gap;
        final double subTop = compTop + compH + gap;
        final double totalH = subTop + subH;

        final double mainW = (W * 0.44).clamp(160.w, 320.w);
        final double mainCenterX = W / 2;

        int leafOffset = 0;
        final compCenters = <double>[];
        final compBoxWidths = <double>[];
        for (final comp in comps) {
          final startX = leafOffset * leafW;
          final endX = (leafOffset + comp.subNodes.length) * leafW;
          compCenters.add((startX + endX) / 2);
          compBoxWidths.add(endX - startX - 8.w);
          leafOffset += comp.subNodes.length;
        }

        final subCenters = <double>[
          for (int i = 0; i < totalLeaves; i++) (i + 0.5) * leafW,
        ];

        final subWidgets = <Widget>[];
        int lIdx = 0;
        for (int ci = 0; ci < comps.length; ci++) {
          for (int si = 0; si < comps[ci].subNodes.length; si++) {
            final sub = comps[ci].subNodes[si];
            final lx = subCenters[lIdx] - leafW / 2 + 4.w;
            subWidgets.add(
              Positioned(
                top: subTop,
                left: lx,
                width: leafW - 8.w,
                height: subH,
                child: sub.isTextOnly
                    ? _BushouTextBox(text: sub.text, compact: compact)
                    : _BushouCharBox(
                        char: sub.char,
                        text: sub.text,
                        colorKey: comps[ci].colorKey,
                        compact: compact,
                      ),
              ),
            );
            lIdx++;
          }
        }

        return SizedBox(
          height: totalH,
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: _BushouLinePainter(
                    mainCenterX: mainCenterX,
                    mainBottomY: mainH,
                    compCenters: compCenters,
                    compTopY: compTop,
                    compBottomY: compTop + compH,
                    subCenters: subCenters,
                    subTopY: subTop,
                    components: comps,
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: mainCenterX - mainW / 2,
                width: mainW,
                height: mainH,
                child: _MainBox(
                  char: item.kanji,
                  reading: item.reading,
                  isSecond: item.isSecond,
                  compact: compact,
                ),
              ),
              for (int i = 0; i < comps.length; i++)
                Positioned(
                  top: compTop,
                  left: compCenters[i] - compBoxWidths[i] / 2,
                  width: compBoxWidths[i],
                  height: compH,
                  child: _ComponentBox(comp: comps[i], compact: compact),
                ),
              ...subWidgets,
            ],
          ),
        );
      },
    );
  }
}

// ── Line painter ──────────────────────────────────────────────────────────────

class _BushouLinePainter extends CustomPainter {
  final double mainCenterX;
  final double mainBottomY;
  final List<double> compCenters;
  final double compTopY;
  final double compBottomY;
  final List<double> subCenters;
  final double subTopY;
  final List<_BushouComponent> components;

  const _BushouLinePainter({
    required this.mainCenterX,
    required this.mainBottomY,
    required this.compCenters,
    required this.compTopY,
    required this.compBottomY,
    required this.subCenters,
    required this.subTopY,
    required this.components,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p1 = Paint()
      ..color = Colors.white.withValues(alpha: 0.45)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final p2 = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..strokeWidth = 0.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (final cx in compCenters) {
      canvas.drawLine(Offset(mainCenterX, mainBottomY), Offset(cx, compTopY), p1);
    }

    int leafOffset = 0;
    for (int ci = 0; ci < components.length; ci++) {
      final compCx = compCenters[ci];
      for (int si = 0; si < components[ci].subNodes.length; si++) {
        canvas.drawLine(
          Offset(compCx, compBottomY),
          Offset(subCenters[leafOffset + si], subTopY),
          p2,
        );
      }
      leafOffset += components[ci].subNodes.length;
    }
  }

  @override
  bool shouldRepaint(covariant _BushouLinePainter old) =>
      old.mainCenterX != mainCenterX || old.components.length != components.length;
}

// ── Node widgets ──────────────────────────────────────────────────────────────

class _MainBox extends StatelessWidget {
  final String char;
  final String reading;
  final bool isSecond;
  final bool compact;

  const _MainBox({
    required this.char,
    required this.reading,
    required this.isSecond,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    final bg = isSecond ? const Color(0xFF712B13) : const Color(0xFF3C3489);
    final border = isSecond ? const Color(0xFFF0997B) : const Color(0xFFAFA9EC);
    final charColor = isSecond ? const Color(0xFFF5C4B3) : const Color(0xFFCECBF6);
    final subtitleColor = isSecond ? const Color(0xFFF0997B) : const Color(0xFFAFA9EC);

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: border, width: 0.8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            char,
            style: Style().jp(
              fontSize: compact ? 32.sp : 44.sp,
              fontWeight: FontWeight.w500,
              color: charColor,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            reading,
            style: Style().latin(
              fontSize: compact ? 19.sp : 24.sp,
              color: subtitleColor,
            ),
            textAlign: TextAlign.center,
            maxLines: compact ? 1 : 2,
            overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}

class _ComponentBox extends StatelessWidget {
  final _BushouComponent comp;
  final bool compact;

  const _ComponentBox({required this.comp, required this.compact});

  @override
  Widget build(BuildContext context) {
    final bg = _bushouBgColor(comp.colorKey);
    final border = _bushouBorderColor(comp.colorKey);
    final charColor = _bushouTextColor(comp.colorKey);
    final labelColor = _bushouBorderColor(comp.colorKey);

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: border, width: 0.8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 5.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            comp.char,
            style: Style().jp(
              fontSize: compact ? 27.sp : 38.sp,
              fontWeight: FontWeight.w500,
              color: charColor,
            ),
          ),
          Text(
            comp.label,
            style: Style().latin(
              fontSize: compact ? 19.sp : 24.sp,
              color: labelColor,
            ),
            textAlign: TextAlign.center,
            maxLines: compact ? 1 : 2,
            overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
          ),
          Text(
            comp.desc,
            style: Style().latin(
              fontSize: compact ? 18.sp : 22.sp,
              color: labelColor,
            ),
            textAlign: TextAlign.center,
            maxLines: compact ? 1 : 2,
            overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}

class _BushouCharBox extends StatelessWidget {
  final String char;
  final String text;
  final String colorKey;
  final bool compact;

  const _BushouCharBox({
    required this.char,
    required this.text,
    required this.colorKey,
    required this.compact,
  });

  @override
  Widget build(BuildContext context) {
    final bg = _bushouBgColor(colorKey);
    final border = _bushouBorderColor(colorKey);
    final charColor = _bushouTextColor(colorKey);
    final textColor = _bushouBorderColor(colorKey);

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: border, width: 0.8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            char,
            style: Style().jp(
              fontSize: compact ? 24.sp : 34.sp,
              fontWeight: FontWeight.w500,
              color: charColor,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            text,
            style: Style().latin(
              fontSize: compact ? 18.sp : 22.sp,
              color: textColor,
              height: 1.35,
            ),
            textAlign: TextAlign.center,
            maxLines: compact ? 2 : null,
            overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
          ),
        ],
      ),
    );
  }
}

class _BushouTextBox extends StatelessWidget {
  final String text;
  final bool compact;

  const _BushouTextBox({required this.text, required this.compact});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF444441),
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: const Color(0xFFB4B2A9), width: 0.8),
      ),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
      alignment: Alignment.center,
      child: Text(
        text,
        style: Style().latin(
          fontSize: compact ? 18.sp : 22.sp,
          color: const Color(0xFFB4B2A9),
          height: 1.4,
        ),
        textAlign: TextAlign.center,
        maxLines: compact ? 3 : null,
        overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
      ),
    );
  }
}

// ── Legend ────────────────────────────────────────────────────────────────────

class _BushouLegend extends StatelessWidget {
  final List<_BushouComponent> legendComponents;
  const _BushouLegend({required this.legendComponents});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Wrap(
        spacing: 16.w,
        runSpacing: 6.h,
        children: [
          _legendItem(const Color(0xFF3C3489), 'kanji utama'),
          for (final c in legendComponents)
            _legendItem(_bushouBgColor(c.colorKey), _shortLabel(c.label)),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: Style().latin(
            fontSize: 19.sp,
            color: const Color(0xFFC2C0B6),
          ),
        ),
      ],
    );
  }

  String _shortLabel(String label) {
    final idx = label.indexOf(' —');
    final part = idx > 0 ? label.substring(0, idx) : label;
    return 'rad. ${part.trim()}';
  }
}

// ── Legacy tree (fallback when no bushouTree from AI) ─────────────────────────

class _LegacyTreeCard extends StatelessWidget {
  final String kanji;
  final _KanjiTreeData treeData;

  const _LegacyTreeCard({required this.kanji, required this.treeData});

  @override
  Widget build(BuildContext context) {
    final bool hasSecondRoot =
        treeData.root2Char.isNotEmpty &&
        treeData.root2Char != treeData.root1Char &&
        treeData.root2Char != '-';

    return AppCard(
      padding: EdgeInsets.fromLTRB(20.w, 36.h, 20.w, 36.h),
      color: const Color(0xFF131924),
      borderRadius: 18,
      border: Border.all(color: AppColors.lavender.withValues(alpha: 0.15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'ASAL USUL KANJI (ROOTS)',
            style: Style().latin(
              fontSize: 18.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textMuted.withValues(alpha: 0.8),
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 20.h),
          if (hasSecondRoot)
            _DoubleRootNode(
              root1Label: treeData.root1Label,
              root1Char: treeData.root1Char,
              root1Sub: treeData.root1Sub,
              root2Label: treeData.root2Label,
              root2Char: treeData.root2Char,
              root2Sub: treeData.root2Sub,
            )
          else
            _TreeWordNode(
              header: treeData.root1Label,
              character: treeData.root1Char,
              subtitle: treeData.root1Sub,
              borderColor: const Color(0xFFF7A0A0),
            ),
          SizedBox(height: 24.h),
          Icon(Icons.arrow_downward_rounded, size: 32.sp, color: AppColors.textDim),
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.lavender.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'KANJI UTAMA',
              style: Style().latin(
                fontSize: 16.sp,
                fontWeight: FontWeight.w900,
                color: AppColors.lavender,
                letterSpacing: 1.2,
              ),
            ),
          ),
          SizedBox(height: 20.h),
          _TreeWordNode(
            header: treeData.title,
            character: kanji,
            subtitle: 'TARGET',
            borderColor: AppColors.lavender,
            isMain: true,
          ),
          if (treeData.derived.isNotEmpty) ...[
            SizedBox(height: 24.h),
            Icon(Icons.arrow_downward_rounded, size: 32.sp, color: AppColors.textDim),
            SizedBox(height: 24.h),
            Text(
              'DIGUNAKAN PADA KANJI LAIN',
              style: Style().latin(
                fontSize: 18.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.textMuted.withValues(alpha: 0.8),
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 20.h),
            Column(
              children: treeData.derived
                  .map(
                    (d) => Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: _TreeDerivedNode(character: d.char, label: d.label),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}

class _DoubleRootNode extends StatelessWidget {
  final String root1Label;
  final String root1Char;
  final String root1Sub;
  final String root2Label;
  final String root2Char;
  final String root2Sub;

  const _DoubleRootNode({
    required this.root1Label,
    required this.root1Char,
    required this.root1Sub,
    required this.root2Label,
    required this.root2Char,
    required this.root2Sub,
  });

  @override
  Widget build(BuildContext context) {
    final double nodeWidth = 350.w;
    final double gapWidth = 48.w;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              width: nodeWidth,
              child: Text(
                root1Label.toUpperCase(),
                textAlign: TextAlign.center,
                style: Style().latin(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textMuted,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            SizedBox(width: gapWidth),
            SizedBox(
              width: nodeWidth,
              child: Text(
                root2Label.toUpperCase(),
                textAlign: TextAlign.center,
                style: Style().latin(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textMuted,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: nodeWidth,
              alignment: Alignment.center,
              child: _RootBox(
                character: root1Char,
                borderColor: const Color(0xFFF7A0A0),
              ),
            ),
            SizedBox(
              width: gapWidth,
              child: Icon(Icons.add_rounded, size: 32.sp, color: AppColors.textMuted),
            ),
            Container(
              width: nodeWidth,
              alignment: Alignment.center,
              child: _RootBox(
                character: root2Char,
                borderColor: const Color(0xFF8CCCF5),
              ),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: nodeWidth,
              child: Text(
                root1Sub,
                textAlign: TextAlign.center,
                style: Style().latin(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            SizedBox(width: gapWidth),
            SizedBox(
              width: nodeWidth,
              child: Text(
                root2Sub,
                textAlign: TextAlign.center,
                style: Style().latin(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
