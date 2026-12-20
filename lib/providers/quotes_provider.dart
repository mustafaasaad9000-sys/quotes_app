import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/quote.dart';
import '../services/quote_service.dart';
import 'service_providers.dart';

class QuotesState {
  const QuotesState({
    this.quotes = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.error,
  });

  final List<Quote> quotes;
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final String? error;

  QuotesState copyWith({
    List<Quote>? quotes,
    bool? isLoadingMore,
    bool? hasMore,
  }) {
    return QuotesState(
      quotes: quotes ?? this.quotes,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

class QuotesNotifier extends Notifier<QuotesState> {
  static const _pageSize = 10;

  @override
  QuotesState build() {
    Future.microtask(loadFirstPage);
    return const QuotesState(isLoading: true);
  }

  Future<void> loadFirstPage() async {
    state = const QuotesState(isLoading: true);
    try {
      final items = await ref
          .read(quoteServiceProvider)
          .fetchQuotes(skip: 0, limit: _pageSize);
      state = QuotesState(quotes: items, hasMore: items.length == _pageSize);
    } on ApiException catch (e) {
      state = QuotesState(error: e.message);
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true);
    try {
      final items = await ref
          .read(quoteServiceProvider)
          .fetchQuotes(skip: state.quotes.length, limit: _pageSize);
      state = state.copyWith(
        quotes: [...state.quotes, ...items],
        isLoadingMore: false,
        hasMore: items.length == _pageSize,
      );
    } on ApiException {
      state = state.copyWith(isLoadingMore: false);
    }
  }
}

final quotesProvider =
    NotifierProvider<QuotesNotifier, QuotesState>(QuotesNotifier.new);
