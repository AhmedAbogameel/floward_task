part of '../view.dart';

class _WeatherInfo extends StatelessWidget {
  const _WeatherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _infoCard(
            icon: FontAwesomeIcons.city,
            title: 'City Name',
            value: 'Cairo',
          ),
          SizedBox(height: 16),
          _infoCard(
            icon: FontAwesomeIcons.temperatureFull,
            title: 'Temperature',
            value: '43°C',
          ),
          SizedBox(height: 16),
          _infoCard(
            icon: FontAwesomeIcons.cloud,
            title: 'Likely',
            value: 'Rain',
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return BasicCard(
      color: AppColors.gray,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: AppColors.accent,
                size: 20,
              ),
              SizedBox(width: 12),
              AppText(
                title: title,
                fontSize: 16.font,
              ),
            ],
          ),
          SizedBox(height: 12.height),
          AppText(
            title: value,
            fontSize: 24.font,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
