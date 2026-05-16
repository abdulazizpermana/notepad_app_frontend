class Note {
  final int id;
  final int userId;
  final String title;
  final String? body;
  final String createdAt;

  Note({
    required this.id,
    required this.userId,
    required this.title,
    this.body,
    required this.createdAt,
  });

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      userId: json['user_id'],
      title: json['title'],
      body: json['body'],
      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'title': title, 'body': body};
  }
}
