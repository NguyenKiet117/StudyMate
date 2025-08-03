class AppConstants {
  // App Information
  static const String appName = 'StudyMate';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Student Productivity App';
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String schedulesCollection = 'schedules';
  static const String tasksCollection = 'tasks';
  static const String resourcesCollection = 'resources';
  static const String notificationsCollection = 'notifications';
  
  // Local Database
  static const String databaseName = 'studymate.db';
  static const int databaseVersion = 1;
  
  // Storage Paths
  static const String userProfileImages = 'profile_images';
  static const String learningResources = 'learning_resources';
  static const String qrCodes = 'qr_codes';
  
  // API Endpoints
  static const String baseUrl = 'https://api.studymate.com';
  static const String googleDriveApi = 'https://www.googleapis.com/drive/v3';
  static const String dropboxApi = 'https://api.dropboxapi.com/2';
  
  // Performance
  static const int maxLoadTimeMs = 2000; // 2 seconds
  static const double minUptime = 99.5; // 99.5%
  
  // Security
  static const String encryptionAlgorithm = 'AES-256';
  static const int keyLength = 256;
  
  // Notifications
  static const String defaultChannelId = 'studymate_default';
  static const String defaultChannelName = 'StudyMate Notifications';
  static const String defaultChannelDescription = 'General notifications from StudyMate';
  
  // File Types
  static const List<String> supportedFileTypes = [
    'pdf', 'doc', 'docx', 'ppt', 'pptx', 'xls', 'xlsx',
    'txt', 'jpg', 'jpeg', 'png', 'gif', 'mp4', 'mp3'
  ];
  
  static const int maxFileSize = 50 * 1024 * 1024; // 50MB
  
  // Task Priorities
  static const String priorityLow = 'low';
  static const String priorityMedium = 'medium';
  static const String priorityHigh = 'high';
  static const String priorityUrgent = 'urgent';
  
  // Schedule Types
  static const String scheduleTypeClass = 'class';
  static const String scheduleTypeStudy = 'study';
  static const String scheduleTypeExam = 'exam';
  static const String scheduleTypeMeeting = 'meeting';
  static const String scheduleTypePersonal = 'personal';
  
  // Theme Colors
  static const int primaryColorLight = 0xFF2196F3;
  static const int primaryColorDark = 0xFF1976D2;
  static const int accentColor = 0xFFFF9800;
  static const int successColor = 0xFF4CAF50;
  static const int warningColor = 0xFFFFC107;
  static const int errorColor = 0xFFF44336;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Cache Settings
  static const int maxCacheSize = 100 * 1024 * 1024; // 100MB
  static const Duration cacheExpiration = Duration(days: 7);
  
  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;
  
  // QR Code Settings
  static const int qrCodeSize = 200;
  static const String qrCodeErrorCorrection = 'M';
  
  // Offline Settings
  static const int maxOfflineDays = 30;
  static const int syncIntervalMinutes = 15;
  
  // Validation
  static const int minPasswordLength = 8;
  static const int maxTitleLength = 100;
  static const int maxDescriptionLength = 500;
  
  // Error Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String authenticationErrorMessage = 'Authentication failed. Please try again.';
  static const String generalErrorMessage = 'Something went wrong. Please try again.';
  static const String offlineErrorMessage = 'You are offline. Some features may be limited.';
  
  // Success Messages
  static const String taskCreatedMessage = 'Task created successfully!';
  static const String taskUpdatedMessage = 'Task updated successfully!';
  static const String taskDeletedMessage = 'Task deleted successfully!';
  static const String scheduleCreatedMessage = 'Schedule created successfully!';
  static const String resourceUploadedMessage = 'Resource uploaded successfully!';
  
  // Privacy Policy
  static const String privacyPolicyUrl = 'https://studymate.com/privacy';
  static const String termsOfServiceUrl = 'https://studymate.com/terms';
  static const String supportEmail = 'support@studymate.com';
} 