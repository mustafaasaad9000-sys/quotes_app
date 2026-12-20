import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/auth_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/quotes_provider.dart';
import '../widgets/error_view.dart';
import '../widgets/quote_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 200) {
      ref.read(quotesProvider.notifier).loadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quotes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => context.push('/favorites'),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => ref.read(authProvider.notifier).logout(),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    final state = ref.watch(quotesProvider);
    final favorites = ref.watch(favoritesProvider);

    if (state.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state.error != null) {
      return ErrorView(
        message: state.error!,
        onRetry: () => ref.read(quotesProvider.notifier).loadFirstPage(),
      );
    }
    if (state.quotes.isEmpty) {
      return const Center(child: Text('No quotes found.'));
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: state.quotes.length + (state.isLoadingMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == state.quotes.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final quote = state.quotes[index];
        return QuoteCard(
          quote: quote,
          isFavorite: favorites.any((item) => item.id == quote.id),
          onTap: () => context.push('/details', extra: quote),
          onFavoriteTap: () =>
              ref.read(favoritesProvider.notifier).toggle(quote),
        );
      },
    );
  }
}
