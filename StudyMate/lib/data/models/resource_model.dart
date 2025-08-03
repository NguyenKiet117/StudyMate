import 'package:cloud_firestore/cloud_firestore.dart';

class ResourceModel {
  final String id;
  final String userId;
  final String title;
  final String description;
  final String type; // pdf, doc, video, link, image, etc.
  final String? fileUrl;
  final String? localPath;
  final String? fileName;
  final int? fileSize; // in bytes
  final String? fileExtension;
  final String? thumbnailUrl;
  final String? category;
  final List<String>? tags;
  final String? courseCode;
  final String? subject;
  final bool isFavorite;
  final bool isPublic;
  final int downloadCount;
  final DateTime? lastAccessed;
  final DateTime createdAt;
  final DateTime updatedAt;
  final Map<String, dynamic>? metadata;

  ResourceModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.type,
    this.fileUrl,
    this.localPath,
    this.fileName,
    this.fileSize,
    this.fileExtension,
    this.thumbnailUrl,
    this.category,
    this.tags,
    this.courseCode,
    this.subject,
    this.isFavorite = false,
    this.isPublic = false,
    this.downloadCount = 0,
    this.lastAccessed,
    required this.createdAt,
    required this.updatedAt,
    this.metadata,
  });

  factory ResourceModel.fromMap(Map<String, dynamic> map, String documentId) {
    return ResourceModel(
      id: documentId,
      userId: map['userId'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      type: map['type'] ?? 'document',
      fileUrl: map['fileUrl'],
      localPath: map['localPath'],
      fileName: map['fileName'],
      fileSize: map['fileSize'],
      fileExtension: map['fileExtension'],
      thumbnailUrl: map['thumbnailUrl'],
      category: map['category'],
      tags: List<String>.from(map['tags'] ?? []),
      courseCode: map['courseCode'],
      subject: map['subject'],
      isFavorite: map['isFavorite'] ?? false,
      isPublic: map['isPublic'] ?? false,
      downloadCount: map['downloadCount'] ?? 0,
      lastAccessed: map['lastAccessed'] != null 
          ? (map['lastAccessed'] as Timestamp).toDate() 
          : null,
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
      'type': type,
      'fileUrl': fileUrl,
      'localPath': localPath,
      'fileName': fileName,
      'fileSize': fileSize,
      'fileExtension': fileExtension,
      'thumbnailUrl': thumbnailUrl,
      'category': category,
      'tags': tags,
      'courseCode': courseCode,
      'subject': subject,
      'isFavorite': isFavorite,
      'isPublic': isPublic,
      'downloadCount': downloadCount,
      'lastAccessed': lastAccessed,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'metadata': metadata,
    };
  }

  ResourceModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    String? type,
    String? fileUrl,
    String? localPath,
    String? fileName,
    int? fileSize,
    String? fileExtension,
    String? thumbnailUrl,
    String? category,
    List<String>? tags,
    String? courseCode,
    String? subject,
    bool? isFavorite,
    bool? isPublic,
    int? downloadCount,
    DateTime? lastAccessed,
    DateTime? createdAt,
    DateTime? updatedAt,
    Map<String, dynamic>? metadata,
  }) {
    return ResourceModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      type: type ?? this.type,
      fileUrl: fileUrl ?? this.fileUrl,
      localPath: localPath ?? this.localPath,
      fileName: fileName ?? this.fileName,
      fileSize: fileSize ?? this.fileSize,
      fileExtension: fileExtension ?? this.fileExtension,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      category: category ?? this.category,
      tags: tags ?? this.tags,
      courseCode: courseCode ?? this.courseCode,
      subject: subject ?? this.subject,
      isFavorite: isFavorite ?? this.isFavorite,
      isPublic: isPublic ?? this.isPublic,
      downloadCount: downloadCount ?? this.downloadCount,
      lastAccessed: lastAccessed ?? this.lastAccessed,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  String get fileSizeFormatted {
    if (fileSize == null) return 'Unknown';
    
    const units = ['B', 'KB', 'MB', 'GB'];
    int size = fileSize!;
    int unitIndex = 0;
    
    while (size >= 1024 && unitIndex < units.length - 1) {
      size ~/= 1024;
      unitIndex++;
    }
    
    return '${size.toStringAsFixed(1)} ${units[unitIndex]}';
  }

  String get typeIcon {
    switch (type.toLowerCase()) {
      case 'pdf':
        return '📄';
      case 'doc':
      case 'docx':
        return '📝';
      case 'ppt':
      case 'pptx':
        return '📊';
      case 'xls':
      case 'xlsx':
        return '📈';
      case 'video':
      case 'mp4':
      case 'avi':
        return '🎥';
      case 'image':
      case 'jpg':
      case 'jpeg':
      case 'png':
        return '🖼️';
      case 'audio':
      case 'mp3':
        return '🎵';
      case 'link':
        return '🔗';
      default:
        return '📁';
    }
  }

  bool get isDownloaded {
    return localPath != null && localPath!.isNotEmpty;
  }

  bool get isImage {
    return ['jpg', 'jpeg', 'png', 'gif', 'bmp'].contains(fileExtension?.toLowerCase());
  }

  bool get isVideo {
    return ['mp4', 'avi', 'mov', 'wmv', 'flv'].contains(fileExtension?.toLowerCase());
  }

  bool get isAudio {
    return ['mp3', 'wav', 'aac', 'ogg'].contains(fileExtension?.toLowerCase());
  }

  bool get isDocument {
    return ['pdf', 'doc', 'docx', 'txt'].contains(fileExtension?.toLowerCase());
  }

  bool get isSpreadsheet {
    return ['xls', 'xlsx', 'csv'].contains(fileExtension?.toLowerCase());
  }

  bool get isPresentation {
    return ['ppt', 'pptx'].contains(fileExtension?.toLowerCase());
  }

  @override
  String toString() {
    return 'ResourceModel(id: $id, title: $title, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ResourceModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
} 