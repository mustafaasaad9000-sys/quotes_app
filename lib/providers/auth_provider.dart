import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'service_providers.dart';

class AuthNotifier extends Notifier<String?> {
  @override
  String? build() => ref.read(storageServiceProvider).username;

  Future<void> login(String name) async {
    await ref.read(storageServiceProvider).saveUsername(name);
    state = name;
  }

  Future<void> logout() async {
    await ref.read(storageServiceProvider).clearUsername();
    state = null;
  }
}

final authProvider = NotifierProvider<AuthNotifier, String?>(AuthNotifier.new);
