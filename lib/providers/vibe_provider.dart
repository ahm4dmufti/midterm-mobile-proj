import 'package:flutter/material.dart';

import '../models/vibe.dart';
import '../services/unsplash_service.dart';

// VibeProvider: runs the "find your vibe" game.
// We get 2 random photos for every vibe, mix them, and show them one by one.
// Every like gives one point to that photo's vibe. The vibe with the most points wins.
class VibeProvider extends ChangeNotifier {
  final UnsplashService _service = UnsplashService();

  List<VibePhoto> _photos = [];
  int _currentIndex = 0;
  // vibe -> how many of its photos the user liked.
  final Map<Vibe, int> _likes = {};
  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  int get total => _photos.length;
  // The number we show, like "3 / 12" (the index starts at 0, so we add 1).
  int get currentNumber => _currentIndex + 1;

  // True when the user went through all the photos.
  bool get isFinished => _photos.isNotEmpty && _currentIndex >= _photos.length;

  // The photo on the screen now, or null when the game is finished.
  VibePhoto? get currentPhoto => isFinished ? null : _photos[_currentIndex];

  // The vibe with the most likes, or null if the user liked nothing.
  Vibe? get topVibe {
    Vibe? best;
    int bestLikes = 0;
    for (final vibe in allVibes) {
      final likes = _likes[vibe] ?? 0;
      if (likes > bestLikes) {
        best = vibe;
        bestLikes = likes;
      }
    }
    return best;
  }

  // Starts a new game: clears the old answers and gets new photos.
  Future<void> startQuiz() async {
    _photos = [];
    _currentIndex = 0;
    _likes.clear();
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Ask for all 6 vibes at the same time (not one after another),
      // so we only wait as long as the slowest request.
      final results = await Future.wait(
        allVibes.map((vibe) => _service.fetchRandomPhotos(vibe.query, 2)),
      );
      // results[i] holds the photos of allVibes[i].
      for (int i = 0; i < allVibes.length; i++) {
        for (final photo in results[i]) {
          _photos.add(VibePhoto(photo: photo, vibe: allVibes[i]));
        }
      }
      // Mix the photos so the same vibe does not come twice in a row.
      _photos.shuffle();
    } catch (e) {
      _errorMessage = 'error_loading';
    }

    _isLoading = false;
    notifyListeners();
  }

  // The heart: give a point to this photo's vibe, then show the next photo.
  void like() {
    final vibe = currentPhoto!.vibe;
    _likes[vibe] = (_likes[vibe] ?? 0) + 1;
    _currentIndex++;
    notifyListeners();
  }

  // The X: no point, just show the next photo.
  void skip() {
    _currentIndex++;
    notifyListeners();
  }
}
