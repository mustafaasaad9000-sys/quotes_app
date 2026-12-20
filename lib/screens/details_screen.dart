import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/quote.dart';
import '../providers/favorites_provider.dart';

class DetailsScreen extends ConsumerWidget {
  const DetailsScreen({super.key, required this.quote});

  final Quote quote;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final isFavorite = ref
        .watch(favoritesProvider)
        .any((item) => item.id == quote.id);

    return Scaffold(
      appBar: AppBar(title: const Text('Quote')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                '"${quote.text}"',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Text('— ${quote.author}', style: textTheme.titleMedium),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: () =>
                    ref.read(favoritesProvider.notifier).toggle(quote),
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                label: Text(isFavorite ? 'Remove favorite' : 'Add to favorites'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
