part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<PicsumImage> images;
  const HomeState({required this.status, required this.images});
  factory HomeState.initial() => const HomeState(status: HomeStatus.initial, images: []);
  HomeState copyWith({HomeStatus? status, List<PicsumImage>? images}) {
    return HomeState(status: status ?? this.status, images: images ?? this.images);
  }

  @override
  List<Object?> get props => [status, images];
}
