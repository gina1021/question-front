class Event {
  final String id;
  final String title;
  final DateTime startDate;
  final DateTime endDate;
  final String companion;
  final String color;

  Event({
    required this.id,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.companion,
    required this.color,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'companion': companion,
      'color': color,
    };
  }

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      companion: json['companion'],
      color: json['color'],
    );
  }
}
