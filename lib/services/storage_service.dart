import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/quote.dart';

class StorageService {
  StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _usernameKey = 'username';
  static const _favoritesKey = 'favorites';

  String? get username => _prefs.getString(_usernameKey);

  Future<void> saveUsername(String name) =>
      _prefs.setString(_usernameKey, name);

  Future<void> clearUsername() => _prefs.remove(_usernameKey);

  List<Quote> get favorites {
    final raw = _prefs.getStringList(_favoritesKey) ?? [];
    return raw
        .map((item) => Quote.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFavorites(List<Quote> quotes) {
    return _prefs.setStringList(
      _favoritesKey,
      quotes.map((quote) => jsonEncode(quote.toJson())).toList(),
    );
  }
}
