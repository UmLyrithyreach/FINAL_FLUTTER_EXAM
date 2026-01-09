import 'restaurant_type.dart';

class Comment {
  final int rating;
  final String feedback;

  Comment({required this.rating, required this.feedback});
}

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<Comment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    List<Comment>? comments,
  }) : comments = comments ?? [];

  double get averageRating {
    if (comments.isEmpty) {
      return type.star;
    }
    final totalRating = comments.fold<double>(
      0,
      (sum, comment) => sum + comment.rating,
    );
    return totalRating / comments.length;
  }

  void addComment(int rating, String feedback) {
    comments.add(Comment(rating: rating, feedback: feedback));
  }
}
