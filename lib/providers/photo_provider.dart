import 'package:flutter/material.dart';

import '../models/photo.dart';
import '../services/unsplash_service.dart';

// PhotoProvider: keeps the photos of the Home page and the one photo of
// the Details page, plus their loading and error states.
class PhotoProvider extends ChangeNotifier {
  final UnsplashService _service = UnsplashService();

  // ----- Home -----
  List<Photo> _photos = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Photo> get photos => _photos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // ----- Details -----
  Photo? _selectedPhoto;
  bool _isLoadingDetails = false;
  String? _detailsError;

  Photo? get selectedPhoto => _selectedPhoto;
  bool get isLoadingDetails => _isLoadingDetails;
  String? get detailsError => _detailsError;

  // Gets the list of photos for the Home page.
  Future<void> loadPhotos() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners(); // Home shows the spinner.

    try {
      _photos = await _service.fetchPhotos();
    } catch (e) {
      _errorMessage = 'error_loading';
    }

    _isLoading = false;
    notifyListeners(); // Home shows the grid (or the error).
  }

  // Gets ONE photo by its id for the Details page.
  Future<void> loadPhotoById(String id) async {
    _selectedPhoto = null; // forget the photo we showed last time
    _isLoadingDetails = true;
    _detailsError = null;
    notifyListeners();

    try {
      _selectedPhoto = await _service.fetchPhotoById(id);
    } catch (e) {
      _detailsError = 'error_loading';
    }

    _isLoadingDetails = false;
    notifyListeners();
  }
}
