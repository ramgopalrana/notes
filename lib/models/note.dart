class Note {
  String id;
  String title;
  String content;
  bool isPinned;

  Note({
    required this.id,
    required this.title,
    required this.content,
    this.isPinned = false,
  });

  Map<String, dynamic> toJson() {
    return {'id': id, 'title': title, 'content': content, 'isPinned': isPinned};
  }

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      isPinned: json['isPinned'],
    );
  }
}
