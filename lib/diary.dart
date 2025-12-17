class Diary {
  int id;
  String title;
  String content;
  String date;
  String imagename;

  Diary(
    this.id,
    this.title,
    this.content,
    this.date,
    this.imagename,
  );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'date': date,
      'imagename': imagename,
    };
  }

  factory Diary.fromMap(Map<String, dynamic> map) {
    return Diary(
      map['id'],
      map['title'],
      map['content'],
      map['date'],
      map['imagename'],
    );
  }
}