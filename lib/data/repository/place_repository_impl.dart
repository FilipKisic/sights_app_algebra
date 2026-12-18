import 'package:sights_app/data/client/db/hive_database_manager.dart';
import 'package:sights_app/data/client/places_http_client.dart';
import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/domain/model/result.dart';
import 'package:sights_app/domain/repository/place_repository.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final PlacesHttpClient _client;
  final HiveDatabaseManager _databaseManager;

  PlaceRepositoryImpl(this._client, this._databaseManager);

  @override
  Future<Result<List<Place>>> getAllPlaces() async {
    try {
      final result = await _client.getAllPlaces();
      final favorites = _databaseManager.getFavorites();

      result.forEach((place) {
        if (favorites.contains(place)) {
          place.isFavorite = true;
        }
      });

      return Result.ok(result);
    } catch (e) {
      return Result.error(Exception('There was a network error.'));
    }
  }

  @override
  List<Place> getAllFavorites() => _databaseManager.getFavorites();

  @override
  void removeFavorite(Place place) => _databaseManager.removeFavorite(place);

  @override
  void setFavorite(Place place) => _databaseManager.saveFavorite(place);
}
