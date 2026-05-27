part of 'vocab_sensei_screen.dart';

class _RootBox extends StatelessWidget {
  final String character;
  final Color borderColor;

  const _RootBox({required this.character, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 82.w,
      height: 82.h,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: 2),
      ),
      alignment: Alignment.center,
      child: Text(
        character,
        style: Style().jp(
          fontSize: 38.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.text,
        ),
      ),
    );
  }
}

class _TreeWordNode extends StatelessWidget {
  final String header;
  final String character;
  final String subtitle;
  final Color borderColor;
  final bool isMain;

  const _TreeWordNode({
    required this.header,
    required this.character,
    required this.subtitle,
    required this.borderColor,
    this.isMain = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          header.toUpperCase(),
          textAlign: TextAlign.center,
          style: Style().latin(
            fontSize: 24.sp,
            fontWeight: FontWeight.w800,
            color: isMain ? AppColors.text : AppColors.textMuted,
            letterSpacing: 0.5,
          ),
        ),
        SizedBox(height: 8.h),
        Container(
          width: isMain ? 130.w : 110.w,
          height: isMain ? 130.h : 110.h,
          decoration: BoxDecoration(
            color: isMain ? AppColors.bg : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: isMain ? 2.5 : 2),
            boxShadow: isMain
                ? [
                    BoxShadow(
                      color: borderColor.withValues(alpha: 0.3),
                      blurRadius: 12,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            character,
            style: Style().jp(
              fontSize: isMain ? 82.sp : 62.sp,
              fontWeight: FontWeight.w700,
              color: isMain ? AppColors.lavender : AppColors.text,
            ),
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: Style().latin(
            fontSize: 24.sp,
            fontWeight: isMain ? FontWeight.w900 : FontWeight.w700,
            color: isMain ? AppColors.lavender : AppColors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _TreeDerivedNode extends StatelessWidget {
  final String character;
  final String label;

  const _TreeDerivedNode({required this.character, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              color: AppColors.bg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.line.withValues(alpha: 0.5)),
            ),
            child: Text(
              character,
              style: Style().jp(
                fontSize: 48.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.text,
              ),
            ),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 4.h),
              child: Text(
                label,
                style: Style().latin(
                  fontSize: 32.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textMuted,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _KanjiTreeData {
  final String title;
  final String root1Char;
  final String root1Label;
  final String root1Sub;
  final String root2Char;
  final String root2Label;
  final String root2Sub;
  final List<_KanjiDerivedData> derived;

  const _KanjiTreeData({
    required this.title,
    required this.root1Char,
    required this.root1Label,
    required this.root1Sub,
    required this.root2Char,
    required this.root2Label,
    required this.root2Sub,
    required this.derived,
  });
}

class _KanjiDerivedData {
  final String char;
  final String label;

  const _KanjiDerivedData({required this.char, required this.label});
}

// ── Bushou tree data structures ──────────────────────────────────────────────

class _BushouSubNode {
  final String char;
  final String text;
  const _BushouSubNode({required this.char, required this.text});
  bool get isTextOnly => char.isEmpty;
}

class _BushouComponent {
  final String char;
  final String label;
  final String desc;
  final String colorKey;
  final List<_BushouSubNode> subNodes;
  const _BushouComponent({
    required this.char,
    required this.label,
    required this.desc,
    required this.colorKey,
    required this.subNodes,
  });
}


