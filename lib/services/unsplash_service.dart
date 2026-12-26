import 'dart:convert';

import 'package:http/http.dart' as http;

import '../api_key.dart';
import '../models/photo.dart';

// UnsplashService: ALL the GET requests to the Unsplash API live here.
// The providers call these functions; the pages never call the API directly.
class UnsplashService {
  // HOME: a list of vintage photos (we search Unsplash for "vintage").
  Future<List<Photo>> fetchPhotos() async {
    final url = Uri.parse(
      'https://api.unsplash.com/search/photos?query=vintage&per_page=30&client_id=$unsplashKey',
    );
    final response = await http.get(url);
    // 200 means OK. Anything else is an error, and the provider catches it.
    if (response.statusCode != 200) throw Exception('Could not load photos');

    // The search answer is a Map; the photos are in its "results" list.
    // We turn every item into a Photo with fromJson.
    final List data = jsonDecode(response.body)['results'];
    return data.map((item) => Photo.fromJson(item)).toList();
  }

  // DETAILS: one photo by its id.
  Future<Photo> fetchPhotoById(String id) async {
    final url = Uri.parse(
      'https://api.unsplash.com/photos/$id?client_id=$unsplashKey',
    );
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Could not load photo');

    return Photo.fromJson(jsonDecode(response.body));
  }

  // VIBE: "count" random photos about one topic, for example "nature".
  Future<List<Photo>> fetchRandomPhotos(String query, int count) async {
    final url = Uri.parse(
      'https://api.unsplash.com/photos/random?query=$query&count=$count&client_id=$unsplashKey',
    );
    final response = await http.get(url);
    if (response.statusCode != 200) throw Exception('Could not load photos');

    final List data = jsonDecode(response.body);
    return data.map((item) => Photo.fromJson(item)).toList();
  }
}
