part of 'cubit.dart';

abstract class HomeStates {
  HomeStates newInstance();
}

class HomeInit extends HomeStates {
  @override
  HomeStates newInstance() => HomeInit();
}

class HomeError extends HomeStates {
  final AppException exception;

  HomeError(this.exception);

  @override
  HomeStates newInstance() => HomeError(exception);
}

class HomeLoaded extends HomeStates {
  final Weather weather;

  HomeLoaded(this.weather);

  @override
  HomeStates newInstance() => HomeLoaded(weather);
}

class HomeLoading extends HomeStates {
  @override
  HomeStates newInstance() => HomeLoading();
}
