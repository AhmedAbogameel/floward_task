import 'package:floward_task/core/helpers/dimensions.dart';
import 'package:floward_task/core/route_utils/route_utils.dart';
import 'package:floward_task/widgets/app_app_bar.dart';
import 'package:floward_task/widgets/app_button.dart';
import 'package:floward_task/widgets/app_loading_indicator.dart';
import 'package:floward_task/widgets/app_text.dart';
import 'package:floward_task/widgets/app_text_field.dart';
import 'package:floward_task/widgets/basic_card_decoration.dart';
import 'package:floward_task/widgets/snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../core/helpers/app_colors/app_colors.dart';
import '../../widgets/app_sheet.dart';
import 'cubit.dart';

part 'widgets/feedback_dialog.dart';
part 'widgets/profile_info.dart';
part 'widgets/weather_info.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.of(context);
    return Scaffold(
      appBar: AppAppBar(
        title: 'Home',
        actions: [
          IconButton(
            icon: Icon(
              FontAwesomeIcons.solidComment,
              color: AppColors.accent,
            ),
            onPressed: _FeedbackSheet(cubit: cubit).show,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: BlocBuilder<HomeCubit, HomeStates>(
          builder: (context, state) {
            return Column(
              children: [
                if (cubit.imageUrl != null) _ProfileInfo(),
                AppTextField(
                  leading: Icon(
                    FontAwesomeIcons.magnifyingGlass,
                    size: 16,
                    color: AppColors.accent,
                  ),
                  label: 'Search',
                  hint: 'ex: Cairo',
                  onChanged: cubit.searchWeather,
                ),
                SizedBox(height: 24),
                if (state is HomeLoading)
                  AppLoadingIndicator()
                else if (state is HomeError)
                  AppText(title: state.exception.message)
                else if (state is HomeLoaded)
                  _WeatherInfo(),
              ],
            );
          },
        ),
      ),
    );
  }
}
