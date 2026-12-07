import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/presentation/places/list/widget/rating_stars.dart';
import 'package:sights_app/presentation/style/app_colors.dart';
import 'package:sights_app/presentation/style/text_styles.dart';

class PlaceCard extends ConsumerStatefulWidget {
  final Place place;

  const PlaceCard({super.key, required this.place});

  @override
  ConsumerState<PlaceCard> createState() => _PlaceCardState();
}

class _PlaceCardState extends ConsumerState<PlaceCard> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.place.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: .all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryColor, AppColors.secondaryColor],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(widget.place.imageUrl, width: 140, height: 100, fit: .cover),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .start,
              children: [
                Text(widget.place.title, style: AppTextStyles.cardTitle, overflow: .ellipsis),
                Text(widget.place.address, style: AppTextStyles.cardSubtitle, overflow: .ellipsis),
                Text('${widget.place.lat}, ${widget.place.lng}', style: AppTextStyles.cardText),
                Spacer(),
                RatingStars(rating: widget.place.rating),
              ],
            ),
          ),
          IconButton(
            icon: Icon(widget.place.isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded, color: Colors.white),
            onPressed: () {
              setState(() => isFavorite = !isFavorite);
              widget.place.isFavorite
                ? ref.read(favoriteListControllerProvider.notifier).removeFavorite(widget.place)
                : ref.read(favoriteListControllerProvider.notifier).setAsFavorite(widget.place);
            },
          ),
        ],
      ),
    );
  }
}
