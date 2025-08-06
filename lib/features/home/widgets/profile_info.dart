part of '../view.dart';

class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(cubit.imageUrl!),
            radius: 28,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title: 'Welcome',
                  fontWeight: FontWeight.w500,
                  color: AppColors.accent,
                  fontSize: 12.font,
                ),
                SizedBox(height: 8.height),
                AppText(
                  title: '${cubit.name}',
                  fontWeight: FontWeight.w700,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
