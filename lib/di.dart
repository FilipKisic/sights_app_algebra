import 'package:dio/dio.dart';
import 'package:riverpod/riverpod.dart';
import 'package:sights_app/data/client/auth_client.dart';
import 'package:sights_app/data/client/places_http_client.dart';
import 'package:sights_app/data/repository/auth_repository_impl.dart';
import 'package:sights_app/data/repository/place_repository_impl.dart';
import 'package:sights_app/domain/repository/auth_repository.dart';
import 'package:sights_app/domain/repository/place_repository.dart';
import 'package:sights_app/presentation/authentication/sign_in/controller/sign_in_controller.dart';
import 'package:sights_app/presentation/authentication/sign_in/controller/state/sign_in_state.dart';
import 'package:sights_app/presentation/favorite/controller/favorite_list_controller.dart';
import 'package:sights_app/presentation/favorite/controller/state/favorite_list_state.dart';
import 'package:sights_app/presentation/places/list/controller/place_list_controller.dart';
import 'package:sights_app/presentation/places/list/controller/state/place_list_state.dart';

import 'data/client/db/hive_database_manager.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

///*********** CLIENTS *********** ///
final authClientProvider = Provider<AuthClient>(
  (ref) => AuthClient(),
);

final placesHttpClientProvider = Provider<PlacesHttpClient>(
  (ref) => PlacesHttpClient(ref.watch(dioProvider)),
);

///*********** DATABASE *********** ///
final hiveDatabaseManagerProvider = Provider<HiveDatabaseManager>(
  (ref) => HiveDatabaseManager(),
);

///*********** REPOSITORIES *********** ///
final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepositoryImpl(ref.watch(authClientProvider)),
);

final placeRepositoryProvider = Provider<PlaceRepository>(
  (ref) => PlaceRepositoryImpl(
    ref.watch(placesHttpClientProvider),
    ref.watch(hiveDatabaseManagerProvider),
  ),
);

///*********** CONTROLLERS *********** ///
final signInControllerProvider = NotifierProvider<SignInController, SignInState>(
  () => SignInController(),
);

final placeListControllerProvider = NotifierProvider<PlaceListController, PlaceListState>(
  () => PlaceListController(),
);

final favoriteListControllerProvider = NotifierProvider<FavoriteListController, FavoriteListState>(
  () => FavoriteListController(),
);
