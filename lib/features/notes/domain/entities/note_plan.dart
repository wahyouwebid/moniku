import 'package:equatable/equatable.dart';

class NotePlan extends Equatable {
  final int id;
  final String title;
  final DateTime eventDate;
  final String? location;
  final String startTime; // HH:mm
  final String endTime;   // HH:mm
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  const NotePlan({
    required this.id,
    required this.title,
    required this.eventDate,
    this.location,
    required this.startTime,
    required this.endTime,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  NotePlan copyWith({
    int? id,
    String? title,
    DateTime? eventDate,
    String? location,
    String? startTime,
    String? endTime,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NotePlan(
      id: id ?? this.id,
      title: title ?? this.title,
      eventDate: eventDate ?? this.eventDate,
      location: location ?? this.location,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, title, eventDate, location, startTime, endTime, notes, createdAt, updatedAt];
}

