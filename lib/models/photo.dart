// Photo: holds the data of ONE picture that comes from the Unsplash API.
class Photo {
  // The id Unsplash gives the photo. We use it to ask for its details.
  final String id;

  // The name of the photo. Unsplash calls it "alt_description".
  final String title;

  // A longer text about the photo (it can be empty).
  final String description;

  // A small version of the picture, for the Home grid.
  final String smallUrl;

  // A big version of the picture, for the Details and Vibe pages.
  final String regularUrl;

  // How many people liked the photo (we show it like the "price").
  final int likes;

  const Photo({
    required this.id,
    required this.title,
    required this.description,
    required this.smallUrl,
    required this.regularUrl,
    required this.likes,
  });

  // fromJson: turns one photo from the API (a Map) into a Photo object.
  // "??" means: if the left value is null, use the right value instead.
  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      title: json['alt_description'] ?? '',
      description: json['description'] ?? '',
      smallUrl: json['urls']['small'],
      regularUrl: json['urls']['regular'],
      likes: json['likes'] ?? 0,
    );
  }
}
