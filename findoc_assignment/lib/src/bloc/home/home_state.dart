import '../../models/image_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<ImageModel> images;
  HomeLoaded(this.images);
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
