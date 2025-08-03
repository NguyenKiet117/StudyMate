import 'package:cloud_firestore/cloud_firestore.dart';

class ScheduleModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final DateTime startTime;
  final DateTime endTime;
  final String type; // class, study, exam, meeting, personal
  final String? location;
  final String? instructor;
  final String? courseCode;
  final List<String>? attendees;
  final bool isRecurring;
  final String? recurrencePattern; // daily, weekly, monthly
  final DateTime? recurrenceEndDate;
  final bool isAllDay;
  final String? color;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  ScheduleModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.startTime,
    required this.endTime,
    required this.type,
    this.location,
    this.instructor,
    this.courseCode,
    this.attendees,
    this.isRecurring = false,
    this.recurrencePattern,
    this.recurrenceEndDate,
    this.isAllDay = false,
    this.color,
    this.isCompleted = false,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  factory ScheduleModel.fromMap(Map<String, dynamic> map, String documentId) {
    return ScheduleModel(
      id: documentId,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      startTime: (map['startTime'] as Timestamp).toDate(),
      endTime: (map['endTime'] as Timestamp).toDate(),
      type: map['type'] ?? 'personal',
      location: map['location'],
      instructor: map['instructor'],
      courseCode: map['courseCode'],
      attendees: List<String>.from(map['attendees'] ?? []),
      isRecurring: map['isRecurring'] ?? false,
      recurrencePattern: map['recurrencePattern'],
      recurrenceEndDate: map['recurrenceEndDate'] != null 
          ? (map['recurrenceEndDate'] as Timestamp).toDate() 
          : null,
      isAllDay: map['isAllDay'] ?? false,
      color: map['color'],
      isCompleted: map['isCompleted'] ?? false,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
      updatedAt: (map['updatedAt'] as Timestamp).toDate(),
      metadata: map['metadata'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'title': title,
      'description': description,
      'startTime': startTime,
      'endTime': endTime,
      'type': type,
      'location': location,
      'instructor': instructor,
      'courseCode': courseCode,
      'attendees': attendees,
      'isRecurring': isRecurring,
      'recurrencePattern': recurrencePattern,
      'recurrenceEndDate': recurrenceEndDate,
      'isAllDay': isAllDay,
      'color': color,
      'isCompleted': isCompleted,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'metadata': metadata,
    };
  }

  ScheduleModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    DateTime? startTime,
    DateTime? endTime,
    String? type,
    String? location,
    String? instructor,
    String? courseCode,
    List<String>? attendees,
    bool? isRecurring,
    String? recurrencePattern,
    DateTime? recurrenceEndDate,
    bool? isAllDay,
    String? color,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return ScheduleModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      type: type ?? this.type,
      location: location ?? this.location,
      instructor: instructor ?? this.instructor,
      courseCode: courseCode ?? this.courseCode,
      attendees: attendees ?? this.attendees,
      isRecurring: isRecurring ?? this.isRecurring,
      recurrencePattern: recurrencePattern ?? this.recurrencePattern,
      recurrenceEndDate: recurrenceEndDate ?? this.recurrenceEndDate,
      isAllDay: isAllDay ?? this.isAllDay,
      color: color ?? this.color,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  Duration get duration => endTime.difference(startTime);

  bool get isToday {
    final now = DateTime.now();
    return startTime.year == now.year &&
           startTime.month == now.month &&
           startTime.day == now.day;
  }

  bool get isUpcoming {
    return startTime.isAfter(DateTime.now());
  }

  bool get isOverdue {
    return endTime.isBefore(DateTime.now()) && !isCompleted;
  }

  @override
  String toString() {
    return 'ScheduleModel(id: $id, title: $title, startTime: $startTime, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ScheduleModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
} 