import 'package:cloud_firestore/cloud_firestore.dart';

class TaskModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String priority; // low, medium, high, urgent
  final DateTime dueDate;
  final DateTime? completedAt;
  final bool isCompleted;
  final int progress; // 0-100
  final String? category;
  final List<String>? tags;
  final String? assignedTo;
  final String? scheduleId; // linked schedule if any
  final List<String>? attachments;
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  TaskModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.priority,
    required this.dueDate,
    this.completedAt,
    this.isCompleted = false,
    this.progress = 0,
    this.category,
    this.tags,
    this.assignedTo,
    this.scheduleId,
    this.attachments,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  factory TaskModel.fromMap(Map<String, dynamic> map, String documentId) {
    return TaskModel(
      id: documentId,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      priority: map['priority'] ?? 'medium',
      dueDate: (map['dueDate'] as Timestamp).toDate(),
      completedAt: map['completedAt'] != null 
          ? (map['completedAt'] as Timestamp).toDate() 
          : null,
      isCompleted: map['isCompleted'] ?? false,
      progress: map['progress'] ?? 0,
      category: map['category'],
      tags: List<String>.from(map['tags'] ?? []),
      assignedTo: map['assignedTo'],
      scheduleId: map['scheduleId'],
      attachments: List<String>.from(map['attachments'] ?? []),
      notes: map['notes'],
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
      'priority': priority,
      'dueDate': dueDate,
      'completedAt': completedAt,
      'isCompleted': isCompleted,
      'progress': progress,
      'category': category,
      'tags': tags,
      'assignedTo': assignedTo,
      'scheduleId': scheduleId,
      'attachments': attachments,
      'notes': notes,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'metadata': metadata,
    };
  }

  TaskModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? priority,
    DateTime? dueDate,
    DateTime? completedAt,
    bool? isCompleted,
    int? progress,
    String? category,
    List<String>? tags,
    String? assignedTo,
    String? scheduleId,
    List<String>? attachments,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return TaskModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      completedAt: completedAt ?? this.completedAt,
      isCompleted: isCompleted ?? this.isCompleted,
      progress: progress ?? this.progress,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      assignedTo: assignedTo ?? this.assignedTo,
      scheduleId: scheduleId ?? this.scheduleId,
      attachments: attachments ?? this.attachments,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  bool get isOverdue {
    return dueDate.isBefore(DateTime.now()) && !isCompleted;
  }

  bool get isDueToday {
    final now = DateTime.now();
    return dueDate.year == now.year &&
           dueDate.month == now.month &&
           dueDate.day == now.day;
  }

  bool get isDueSoon {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    return dueDate.isBefore(tomorrow) && !isCompleted;
  }

  int get daysUntilDue {
    final now = DateTime.now();
    return dueDate.difference(now).inDays;
  }

  String get priorityColor {
    switch (priority.toLowerCase()) {
      case 'urgent':
        return '#F44336'; // Red
      case 'high':
        return '#FF9800'; // Orange
      case 'medium':
        return '#2196F3'; // Blue
      case 'low':
        return '#4CAF50'; // Green
      default:
        return '#2196F3'; // Blue
    }
  }

  String get statusText {
    if (isCompleted) return 'Completed';
    if (isOverdue) return 'Overdue';
    if (isDueToday) return 'Due Today';
    if (isDueSoon) return 'Due Soon';
    return 'Upcoming';
  }

  @override
  String toString() {
    return 'TaskModel(id: $id, title: $title, priority: $priority, dueDate: $dueDate)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TaskModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
} 