import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/domain/repository/place_repository.dart';
import 'package:sights_app/presentation/places/favorites/controller/state/favorite_list_state.dart';

class FavoriteListController extends Notifier<FavoriteListState> {
  late final PlaceRepository _placeRepository;

  @override
  FavoriteListState build() {
    _placeRepository = ref.read(placeRepositoryProvider);
    final places = _placeRepository.getFavorites();
    return places.isEmpty ? EmptyState() : FilledState(places);
  }

  void loadFavorites() {
    final places = _placeRepository.getFavorites();
    state = places.isEmpty ? EmptyState() : FilledState(places);
  }

  void setAsFavorite(Place place) {
    _placeRepository.setAsFavorite(place);
    place.isFavorite = true;
    loadFavorites();
    ref.read(placeListControllerProvider.notifier).updateWithValue(place);
  }

  void removeFromFavorites(Place place) {
    _placeRepository.removeFromFavorites(place);
    place.isFavorite = false;
    loadFavorites();
    ref.read(placeListControllerProvider.notifier).updateWithValue(place);
  }
}