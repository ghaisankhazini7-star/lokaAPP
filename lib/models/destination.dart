/// Represents a sample tour package shown on a destination's detail screen.
class TourPackage {
  const TourPackage({
    required this.title,
    required this.duration,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.imageUrl,
  });

  final String title;
  final String duration;
  final String price;
  final String rating;
  final String reviews;
  final String imageUrl;
}

/// Model class representing a single Indonesian travel destination.
class Destination {
  const Destination({
    required this.name,
    required this.country,
    required this.location,
    required this.category,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.hours,
    required this.description,
    required this.facilities,
    required this.imageAsset,
    required this.tours,
  });

  final String name;
  final String country;
  final String location;
  final String category;
  final String rating;
  final String reviews;
  final String price;
  final String hours;
  final String description;
  final List<String> facilities;
  final String imageAsset;
  final List<TourPackage> tours;
}
