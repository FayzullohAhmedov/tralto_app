
class TripPackage {
  final String image;
  final String title;
  final String subtitle;
  final double rating;
  bool isBookmarked;
  bool isSelected;

  TripPackage({
    required this.image,
    required this.title,
    required this.subtitle,
    required this.rating,
    this.isBookmarked = false,
    this.isSelected = false,
  });
}