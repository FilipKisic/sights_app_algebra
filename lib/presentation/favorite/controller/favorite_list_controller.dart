import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/domain/repository/place_repository.dart';
import 'package:sights_app/presentation/favorite/controller/state/favorite_list_state.dart';

class FavoriteListController extends Notifier<FavoriteListState> {
  late final PlaceRepository _placeRepository;

  @override
  FavoriteListState build() {
    _placeRepository = ref.read(placeRepositoryProvider);
    final places = _placeRepository.getAllFavorites();
    return places.isEmpty ? EmptyState() : FilledState(places);
  }

  void getAllFavorites() {
    final places = _placeRepository.getAllFavorites();
    state = places.isEmpty ? EmptyState() : FilledState(places);
  }

  void setAsFavorite(Place place) {
    _placeRepository.setFavorite(place);
    getAllFavorites();
    place.isFavorite = true;
    ref.read(placeListControllerProvider.notifier).updateWithValue(place);
  }

  void removeFavorite(Place place) {
    _placeRepository.removeFavorite(place);
    getAllFavorites();
    place.isFavorite = false;
    ref.read(placeListControllerProvider.notifier).updateWithValue(place);
  }
}
