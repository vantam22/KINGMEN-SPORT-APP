class Post {
  String id = '';
  String image = '';
  String authorName = '';
  String authorEmail = '';
  String content = '';
  String createDate = '';
  String updateDate = '';
  double rating = 0.0;

  Post(
      {required this.id,
      required this.image,
      required this.authorName,
      required this.authorEmail,
      required this.content,
      required this.createDate,
      required this.updateDate,
      required this.rating});

  Post.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    image = json['image'];
    authorName = json['author_name'];
    authorEmail = json['author_email'];
    content = json['content'];
    createDate = json['create_date'];
    updateDate = json['update_date'];
    rating = json['rating'] ?? 0.0;
  }
}
