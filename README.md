# Quotes App

A simple Flutter app that shows quotes from the DummyJSON API. Users can log in, scroll through quotes (with pagination), open a quote's details, and save favorites that persist after restarting the app.

## Screens
- Login (form with validation, route guard)
- Home (quotes list, pagination, loading / error / empty states, retry)
- Details (data passed from the list)
- Favorites (saved locally)

## Packages
- flutter_riverpod – state management (see below)
- go_router – navigation + redirect guard
- dio – networking
- shared_preferences – local storage (login name + favorites)

## State management (Riverpod)
- `authProvider` (NotifierProvider): the logged-in user; the router redirect reads it.
- `quotesProvider` (NotifierProvider): list, loading, error and pagination state.
- `favoritesProvider` (NotifierProvider): favorites, saved through `StorageService`.
- Services (`QuoteService`, `StorageService`) are exposed with `Provider`.
- Flow: Widget -> `ref.read(...notifier)` -> service -> new state -> `ref.watch` rebuilds the UI.

## Screenshots
(Add your screenshots here)

## Run
```
flutter pub get
flutter run
```
