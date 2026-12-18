import 'package:hive_ce_flutter/adapters.dart';
import 'package:sights_app/domain/model/place.dart';

const String BOX_NAME = 'favorites';

class HiveDatabaseManager {
  void saveFavorite(Place place) => Hive.box(BOX_NAME).put(place.id, place);

  List<Place> getFavorites() => Hive.box(BOX_NAME).values.cast<Place>().toList();

  void removeFavorite(Place place) => Hive.box(BOX_NAME).delete(place.id);
}