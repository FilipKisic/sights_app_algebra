import 'package:sights_app/domain/model/place.dart';

sealed class FavoriteListState {}

final class EmptyState extends FavoriteListState {}

final class FilledState extends FavoriteListState {
  final List<Place> favoritePlaces;

  FilledState(this.favoritePlaces);
}