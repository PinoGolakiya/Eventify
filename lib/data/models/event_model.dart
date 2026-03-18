class EventModel {
  String? id;
  String title;
  String date;
  String location;
  int totalSeats;
  int availableSeats;
  String description;

  EventModel({
    this.id,
    required this.title,
    required this.date,
    required this.location,
    required this.totalSeats,
    required this.availableSeats,
    required this.description,
  });

  factory EventModel.fromJson(Map<String, dynamic> json, String id) {
    return EventModel(
      id: id,
      title: json['title'],
      date: json['date'],
      location: json['location'],
      totalSeats: json['totalSeats'],
      availableSeats: json['availableSeats'],
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'date': date,
      'location': location,
      'totalSeats': totalSeats,
      'availableSeats': availableSeats,
      'description': description,
    };
  }
}