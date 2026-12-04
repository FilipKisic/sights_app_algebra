import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/presentation/places/favorites/controller/state/favorite_list_state.dart';
import 'package:sights_app/presentation/places/widget/place_card.dart';
import 'package:sights_app/presentation/style/app_text_styles.dart';

class FavoritesScreen extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(favoriteListControllerProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const .all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text('Favorites', style: AppTextStyles.title),
              const SizedBox(height: 10),
              Expanded(
                child: switch (state) {
                  EmptyState() => EmptyFavoriteState(),
                  FilledState(favoritePlaces: final favorites) => ListView.separated(
                    itemCount: favorites.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) => PlaceCard(place: favorites[index]),
                  ),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyFavoriteState extends StatelessWidget {
  const EmptyFavoriteState({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Image.asset('assets/images/empty_favorites.png', width: 200),
          const SizedBox(height: 20),
          Text('No favorites yet.', style: AppTextStyles.stateTitle),
          const SizedBox(height: 5),
          Text('Click on heart icon to make\nsome place favorite.', textAlign: .center,),
        ],
      ),
    );
  }
}

