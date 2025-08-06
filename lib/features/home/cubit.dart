import 'dart:async';

import 'package:floward_task/core/exceptions/app_exception.dart';
import 'package:floward_task/core/models/weather.dart';
import 'package:floward_task/widgets/app_loading_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/datasources/weather_datasource.dart';
import '../profile/method_channel_handler.dart';

part 'states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInit());

  static HomeCubit of(BuildContext context) => BlocProvider.of(context);

  final _datasource = WeatherDatasource();
  final _profileChannel = ProfileMethodChannelHandler();
  Timer? _searchDebounce;
  String? name, email, imageUrl;
  String? feedbackMessage;

  Future<void> searchWeather(String city) async {
    final searchText = city.trim();
    if (searchText.isEmpty) {
      _emit(HomeInit());
      return;
    }
    _searchDebounce?.cancel();
    _searchDebounce = Timer(
      Duration(milliseconds: 1200),
      () async {
        await AppLoadingIndicator.show();
        final result = await _datasource.getCityWeather(
          city: searchText,
        );
        result.fold(
          (l) => _emit(HomeLoaded(l)),
          (r) => _emit(HomeError(r)),
        );
        await AppLoadingIndicator.hide();
      },
    );
  }

  Future<void> init() async {
    _profileChannel.init(
      onSubmitted: (name, email, imageUrl) {
        this.name = name;
        this.email = email;
        this.imageUrl = imageUrl;
        _emit(state.newInstance());
      },
      onProfileViewAppeared: () {
        if (feedbackMessage != null) {
          ProfileMethodChannelHandler().sendFeedback(message: feedbackMessage!);
        }
      },
      onProfileViewDisappeared: () => feedbackMessage = null,
    );
  }

  bool get isStateLoading {
    return state is HomeLoading;
  }

  void _emit(HomeStates state) {
    if (!isClosed) {
      emit(state);
    }
  }
}
