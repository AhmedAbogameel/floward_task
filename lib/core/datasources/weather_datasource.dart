import 'package:dartz/dartz.dart';
import 'package:floward_task/core/exceptions/app_exception.dart';

import '../models/weather.dart';
import '../network_utils/network_utils.dart';

class WeatherDatasource {
  Future<Either<Weather, AppException>> getCityWeather({
    required String city,
  }) async {
    final response = await NetworkUtils.get(
      'weather',
      queryParams: {'q': city},
    );
    return response.fold(
      (l) => Left(Weather.fromJson(l.data)),
      (r) => Right(r),
    );
  }
}
