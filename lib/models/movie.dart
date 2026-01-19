class Movie {
  int? id;
  String title;
  int year;
  String genre;
  double rating;
  String description;
  String? imagePath;

  Movie({
    this.id,
    required this.title,
    required this.year,
    required this.genre,
    this.rating = 0.0,
    this.description = '',
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'year': year,
      'genre': genre,
      'rating': rating,
      'description': description,
      'imagePath': imagePath,
    };
  }

  factory Movie.fromMap(Map<String, dynamic> map) {
    return Movie(
      id: map['id'],
      title: map['title'],
      year: map['year'],
      genre: map['genre'],
      rating: map['rating']?.toDouble() ?? 0.0,
      description: map['description'] ?? '',
      imagePath: map['imagePath'],
    );
  }
}