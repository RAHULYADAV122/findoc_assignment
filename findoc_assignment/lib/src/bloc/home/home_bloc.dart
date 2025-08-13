import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/image_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ImageRepository repository;
  HomeBloc(this.repository) : super(HomeInitial()) {
    on<FetchImages>((event, emit) async {
      emit(HomeLoading());
      try {
        final images = await repository.fetchImages();
        emit(HomeLoaded(images));
      } catch (e) {
        emit(HomeError("Failed to fetch images"));
      }
    });
  }
}
