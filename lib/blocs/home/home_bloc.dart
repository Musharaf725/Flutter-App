import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../repositories/picsum_repository.dart';
import '../../models/picsum_image.dart';

part 'home_state.dart';

class HomeBloc extends Cubit<HomeState> {
  final PicsumRepository picsumRepo;
  HomeBloc({required this.picsumRepo}) : super(HomeState.initial());

  Future<void> loadImages() async {
    try {
      emit(state.copyWith(status: HomeStatus.loading));
      final images = await picsumRepo.fetchImages(limit: 10);
      emit(state.copyWith(status: HomeStatus.success, images: images));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }
}