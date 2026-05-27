part of 'vocab_sensei_screen.dart';

class _EvolutionEraData {
  final String era;
  final String year;
  final String script;
  final String char;
  final String desc;
  final Color color;
  final bool isCustomFont;

  const _EvolutionEraData({
    required this.era,
    required this.year,
    required this.script,
    required this.char,
    required this.desc,
    required this.color,
    this.isCustomFont = false,
  });
}

class _TimelineRow extends StatelessWidget {
  final _EvolutionEraData data;
  final bool isLast;

  const _TimelineRow({required this.data, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Era Name & Year
        SizedBox(
          width: 90.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.era,
                style: Style().jp(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.text,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                data.year,
                style: Style().latin(
                  fontSize: 16.sp,
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                data.script,
                style: Style().latin(
                  fontSize: 14.sp,
                  color: data.color.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        // Center: Timeline Dot and line
        SizedBox(
          width: 32.w,
          child: Column(
            children: [
              Container(
                width: 14.w,
                height: 14.h,
                margin: EdgeInsets.only(top: 6.h),
                decoration: BoxDecoration(
                  color: data.color,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: data.color.withValues(alpha: 0.4),
                      blurRadius: 6,
                      spreadRadius: 1,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                Container(
                  width: 2.w,
                  height: 60.h,
                  color: AppColors.line.withValues(alpha: 0.4),
                ),
            ],
          ),
        ),

        // Right Column: Glyph & Description
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 60.w,
                height: 60.h,
                decoration: BoxDecoration(
                  color: AppColors.bg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: data.color.withValues(alpha: 0.35),
                    width: 2,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  data.char,
                  style: data.isCustomFont
                      ? TextStyle(
                          fontFamily: 'Courier New',
                          fontSize: 30.sp,
                          fontWeight: FontWeight.bold,
                          color: data.color,
                        )
                      : Style().jp(
                          fontSize: 30.sp,
                          fontWeight: FontWeight.bold,
                          color: data.color,
                        ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: Text(
                  data.desc,
                  style: Style().latin(
                    fontSize: 18.sp,
                    color: AppColors.text,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

