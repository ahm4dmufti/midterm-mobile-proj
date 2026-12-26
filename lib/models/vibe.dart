import 'photo.dart';

// Vibe: one vintage style the user might like, for example "Vintage Cars".
class Vibe {
  // The translation key of the name, for example 'vibe_cars'.
  final String nameKey;

  // The words we send to Unsplash to get random photos of this vibe.
  // "+" means a space in a link, so 'vintage+car' searches "vintage car".
  final String query;

  const Vibe({required this.nameKey, required this.query});
}

// All the vibes the Vibe page tests. They are all vintage.
const List<Vibe> allVibes = [
  Vibe(nameKey: 'vibe_cars', query: 'vintage+car'),
  Vibe(nameKey: 'vibe_fashion', query: 'vintage+fashion'),
  Vibe(nameKey: 'vibe_music', query: 'vinyl+record'),
  Vibe(nameKey: 'vibe_cameras', query: 'vintage+camera'),
  Vibe(nameKey: 'vibe_interior', query: 'vintage+interior'),
  Vibe(nameKey: 'vibe_streets', query: 'vintage+street'),
];

// VibePhoto: a photo together with the vibe it came from,
// so when the user likes it we know which vibe gets the point.
class VibePhoto {
  final Photo photo;
  final Vibe vibe;

  const VibePhoto({required this.photo, required this.vibe});
}
