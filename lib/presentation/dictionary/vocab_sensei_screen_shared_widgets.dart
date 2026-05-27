part of 'vocab_sensei_screen.dart';

class _InsightCard extends StatelessWidget {
  final IconData icon;
  final Color tint;
  final String title;
  final String body;

  const _InsightCard({
    required this.icon,
    required this.tint,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.all(20.w),
      borderRadius: 6,
      border: Border.all(color: tint.withValues(alpha: 0.25)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 36.sp, color: tint),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Style().latin(
                    fontSize: 32.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.text,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  body,
                  style: Style().latin(
                    fontSize: 34.sp,
                    color: AppColors.textMuted,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHead extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHead({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(0, 32.h, 0, 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: Style().latin(
              fontSize: 32.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.text,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: Style().latin(
                fontSize: 24.sp,
                color: AppColors.textMuted,
                fontWeight: FontWeight.w700,
              ),
            ),
        ],
      ),
    );
  }
}

class _PromptChip extends StatelessWidget {
  final String text;

  const _PromptChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.lavender.withValues(alpha: 0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.auto_awesome_rounded,
            size: 18.sp,
            color: AppColors.lavender,
          ),
          SizedBox(width: 8.w),
          Text(
            text,
            style: Style().latin(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.lavender,
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  final bool isFromCache;
  final VoidCallback onRegenerate;

  const _Footer({required this.isFromCache, required this.onRegenerate});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
      color: AppColors.surface,
      borderRadius: 14,
      border: Border.all(color: AppColors.line, style: BorderStyle.solid),
      child: Row(
        children: [
          Expanded(
            child: Text(
              isFromCache
                  ? 'OpenRouter · Sensei cached'
                  : 'OpenRouter · Generated via AI',
              style: Style().latin(
                fontSize: 24.sp,
                fontWeight: FontWeight.w800,
                color: AppColors.textMuted,
                letterSpacing: 0.4,
              ),
            ),
          ),
          InkWell(
            onTap: onRegenerate,
            borderRadius: BorderRadius.circular(6),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              child: Text(
                'Regenerate',
                style: Style().latin(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.lavender,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SquareButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _SquareButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 120.w,
        height: 100.h,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        child: Icon(icon, size: 42.sp, color: AppColors.text),
      ),
    );
  }
}
