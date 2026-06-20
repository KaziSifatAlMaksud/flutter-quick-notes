class Note {
  String title;
  String description;
  String priority;
  String date;

  Note({
    required this.title,
    required this.description,
    required this.priority,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "description": description,
    "priority": priority,
    "date": date,
  };

  factory Note.fromJson(Map<String, dynamic> json) {
    return Note(
      title: json["title"],
      description: json["description"],
      priority: json["priority"],
      date: json["date"],
    );
  }
}