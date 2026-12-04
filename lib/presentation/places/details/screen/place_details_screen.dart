import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:map_launcher/map_launcher.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/domain/model/place.dart';
import 'package:sights_app/presentation/authentication/sign_in/widget/decorated_main_button.dart';
import 'package:sights_app/presentation/places/widget/rating_stars.dart';
import 'package:sights_app/presentation/style/app_colors.dart';
import 'package:sights_app/presentation/style/app_text_styles.dart';

class PlaceDetailsScreen extends ConsumerStatefulWidget {
  final Place place;

  const PlaceDetailsScreen({super.key, required this.place});

  @override
  ConsumerState<PlaceDetailsScreen> createState() => _PlaceDetailsScreenState();
}

class _PlaceDetailsScreenState extends ConsumerState<PlaceDetailsScreen> {
  var isFavorite = false;

  @override
  void initState() {
    super.initState();
    isFavorite = widget.place.isFavorite;
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.maxFinite,
            height: height * 0.4,
            child: Image.network(
              widget.place.imageUrl!,
              errorBuilder: (context, _, _) => Text('There was an error'),
              fit: .cover,
            ),
          ),
          Column(
            children: [
              SizedBox(height: height * 0.37),
              Container(
                width: double.maxFinite,
                height: height * 0.63,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    const SizedBox(height: 10),
                    FittedBox(
                      fit: .fitWidth,
                      child: Text(widget.place.title, style: AppTextStyles.detailsTitle),
                    ),
                    const SizedBox(height: 5),
                    FittedBox(
                      fit: .fitWidth,
                      child: Text(widget.place.address ?? 'No address', style: AppTextStyles.detailsSubtitle),
                    ),
                    const SizedBox(height: 20),
                    Text('Rating', style: AppTextStyles.detailsRating),
                    RatingStars(
                      rating: widget.place.rating,
                      size: 28,
                      activeColor: AppColors.secondaryColor,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      widget.place.description ?? 'No description',
                      style: AppTextStyles.detailsDescription,
                      textAlign: .justify,
                    ),
                    Spacer(),
                    SafeArea(
                      child: DecoratedMainButton(
                        label: 'Show in maps',
                        onPressed: _openInBrowser,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: height * 0.34,
            right: 50,
            child: IconButton.filled(
              onPressed: () => _toggleFavorite(ref),
              icon: Icon(widget.place.isFavorite ? Icons.favorite_rounded : Icons.favorite_outline_rounded),
              iconSize: 32,
              style: IconButton.styleFrom(
                padding: .all(10),
                backgroundColor: AppColors.secondaryColor,
                foregroundColor: Colors.white,
              ),
            ),
          ),
          Positioned(
            top: 70,
            left: 20,
            child: IconButton.filled(
              onPressed: () => Navigator.of(context).pop(),
              icon: Icon(Icons.chevron_left_rounded),
              iconSize: 32,
              style: IconButton.styleFrom(
                padding: .all(10),
                backgroundColor: Colors.white,
                foregroundColor: AppColors.secondaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openInBrowser() => MapLauncher.marker(.coords(widget.place.lat, widget.place.lng, title: widget.place.title)).show();

  void _toggleFavorite(WidgetRef ref) {
    setState(() => isFavorite = !isFavorite);
    widget.place.isFavorite
      ? ref.read(favoriteListControllerProvider.notifier).removeFromFavorites(widget.place)
      : ref.read(favoriteListControllerProvider.notifier).setAsFavorite(widget.place);
  }
}
