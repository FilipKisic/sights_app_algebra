import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/domain/model/result.dart';

abstract interface class PlaceRepository {
  Future<Result<List<Place>>> getAllPlaces();
  List<Place> getAllFavorites();
  void setFavorite(Place place);
  void removeFavorite(Place place);
}