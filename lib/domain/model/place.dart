import 'package:json_annotation/json_annotation.dart';

part 'place.g.dart';

@JsonSerializable()
class Place {
  final int id;
  final String title;
  final String description;
  final String address;
  final double lat;
  final double lng;
  final int rating;
  final String imageUrl;

  @JsonKey(includeFromJson: false)
  bool isFavorite;

  Place(
    this.id,
    this.title,
    this.description,
    this.address,
    this.lat,
    this.lng,
    this.rating,
    this.imageUrl, {
    this.isFavorite = false,
  });

  factory Place.fromJson(Map<String, dynamic> json) => _$PlaceFromJson(json);

  Map<String, dynamic> toJson() => _$PlaceToJson(this);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Place && id == other.id;

  @override
  int get hashCode =>
      id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      address.hashCode ^
      lat.hashCode ^
      lng.hashCode ^
      rating.hashCode ^
      imageUrl.hashCode ^
      isFavorite.hashCode;
}
