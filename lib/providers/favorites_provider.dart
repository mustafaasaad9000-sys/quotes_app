import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/quote.dart';
import 'service_providers.dart';

class FavoritesNotifier extends Notifier<List<Quote>> {
  @override
  List<Quote> build() => ref.read(storageServiceProvider).favorites;

  void toggle(Quote quote) {
    final exists = state.any((item) => item.id == quote.id);
    state = exists
        ? state.where((item) => item.id != quote.id).toList()
        : [...state, quote];
    ref.read(storageServiceProvider).saveFavorites(state);
  }
}

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<Quote>>(FavoritesNotifier.new);
