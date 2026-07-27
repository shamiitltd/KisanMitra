class PostModel {
  final String id;
  final String author;
  final String authorInitials;
  final String timeLocation;
  final String content;
  final String imageUrl;
  final String expertReply;
  final int likes;
  final int comments;

  PostModel({
    required this.id,
    required this.author,
    required this.authorInitials,
    required this.timeLocation,
    required this.content,
    required this.imageUrl,
    required this.expertReply,
    required this.likes,
    required this.comments,
  });
}
