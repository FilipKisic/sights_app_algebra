import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sights_app/di.dart';
import 'package:sights_app/presentation/favorite/controller/state/favorite_list_state.dart';
import 'package:sights_app/presentation/places/list/widget/place_card.dart';
import 'package:sights_app/presentation/style/text_styles.dart';

class FavoriteScreen extends ConsumerWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(favoriteListControllerProvider);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                'Favorites',
                style: AppTextStyles.mainTitle,
              ),
              switch (state) {
                EmptyState() => Expanded(child: EmptyStateWidget()),
                FilledState(favorites: final favoriteList) => Expanded(
                  child: ListView.separated(
                    itemCount: favoriteList.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (context, index) =>
                        PlaceCard(place: favoriteList[index]),
                  ),
                ),
              },
            ],
          ),
        ),
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Image.asset('assets/images/empty_favorites.png', width: 200),
        const SizedBox(height: 20),
        Text('No favorites yet...', style: AppTextStyles.stateTitle),
        const SizedBox(height: 5),
        Text(
          'Here you will see all your favorite sights. Mark them as favorite by pressing the heart icon.',
          textAlign: .center,
        ),
      ],
    );
  }
}
