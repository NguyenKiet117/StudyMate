import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../constants/app_constants.dart';
import '../../data/models/user_model.dart';
import '../../data/models/schedule_model.dart';
import '../../data/models/task_model.dart';
import '../../data/models/resource_model.dart';

class DatabaseService {
  static Database? _database;
  static final DatabaseService _instance = DatabaseService._internal();

  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Future<void> initialize() async {
    if (_database != null) return;

    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, AppConstants.databaseName);

    _database = await openDatabase(
      path,
      version: AppConstants.databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  static Future<void> _onCreate(Database db, int version) async {
    // Users table
    await db.execute('''
      CREATE TABLE users (
        id TEXT PRIMARY KEY,
        email TEXT NOT NULL,
        displayName TEXT,
        photoUrl TEXT,
        phoneNumber TEXT,
        university TEXT,
        major TEXT,
        yearLevel INTEGER,
        language TEXT,
        theme TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        isActive INTEGER NOT NULL DEFAULT 1,
        preferences TEXT
      )
    ''');

    // Schedules table
    await db.execute('''
      CREATE TABLE schedules (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        startTime TEXT NOT NULL,
        endTime TEXT NOT NULL,
        type TEXT NOT NULL,
        location TEXT,
        instructor TEXT,
        courseCode TEXT,
        attendees TEXT,
        isRecurring INTEGER NOT NULL DEFAULT 0,
        recurrencePattern TEXT,
        recurrenceEndDate TEXT,
        isAllDay INTEGER NOT NULL DEFAULT 0,
        color TEXT,
        isCompleted INTEGER NOT NULL DEFAULT 0,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        metadata TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Tasks table
    await db.execute('''
      CREATE TABLE tasks (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        priority TEXT NOT NULL,
        dueDate TEXT NOT NULL,
        completedAt TEXT,
        isCompleted INTEGER NOT NULL DEFAULT 0,
        progress INTEGER NOT NULL DEFAULT 0,
        category TEXT,
        tags TEXT,
        assignedTo TEXT,
        scheduleId TEXT,
        attachments TEXT,
        notes TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        metadata TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE,
        FOREIGN KEY (scheduleId) REFERENCES schedules (id) ON DELETE SET NULL
      )
    ''');

    // Resources table
    await db.execute('''
      CREATE TABLE resources (
        id TEXT PRIMARY KEY,
        userId TEXT NOT NULL,
        title TEXT NOT NULL,
        description TEXT NOT NULL,
        type TEXT NOT NULL,
        fileUrl TEXT,
        localPath TEXT,
        fileName TEXT,
        fileSize INTEGER,
        fileExtension TEXT,
        thumbnailUrl TEXT,
        category TEXT,
        tags TEXT,
        courseCode TEXT,
        subject TEXT,
        isFavorite INTEGER NOT NULL DEFAULT 0,
        isPublic INTEGER NOT NULL DEFAULT 0,
        downloadCount INTEGER NOT NULL DEFAULT 0,
        lastAccessed TEXT,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        metadata TEXT,
        FOREIGN KEY (userId) REFERENCES users (id) ON DELETE CASCADE
      )
    ''');

    // Create indexes for better performance
    await db.execute('CREATE INDEX idx_schedules_userId ON schedules(userId)');
    await db.execute('CREATE INDEX idx_schedules_startTime ON schedules(startTime)');
    await db.execute('CREATE INDEX idx_tasks_userId ON tasks(userId)');
    await db.execute('CREATE INDEX idx_tasks_dueDate ON tasks(dueDate)');
    await db.execute('CREATE INDEX idx_resources_userId ON resources(userId)');
    await db.execute('CREATE INDEX idx_resources_createdAt ON resources(createdAt)');
  }

  static Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades here
    if (oldVersion < 2) {
      // Add new columns or tables for version 2
    }
  }

  // User operations
  static Future<void> insertUser(UserModel user) async {
    await _database!.insert(
      'users',
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<UserModel?> getUser(String userId) async {
    final maps = await _database!.query(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );

    if (maps.isNotEmpty) {
      return UserModel.fromMap(maps.first);
    }
    return null;
  }

  static Future<void> updateUser(UserModel user) async {
    await _database!.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  static Future<void> deleteUser(String userId) async {
    await _database!.delete(
      'users',
      where: 'id = ?',
      whereArgs: [userId],
    );
  }

  // Schedule operations
  static Future<void> insertSchedule(ScheduleModel schedule) async {
    await _database!.insert(
      'schedules',
      schedule.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<ScheduleModel>> getSchedules(String userId) async {
    final maps = await _database!.query(
      'schedules',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'startTime ASC',
    );

    return maps.map((map) => ScheduleModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<List<ScheduleModel>> getSchedulesByDate(String userId, DateTime date) async {
    final startOfDay = DateTime(date.year, date.month, date.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));

    final maps = await _database!.query(
      'schedules',
      where: 'userId = ? AND startTime >= ? AND startTime < ?',
      whereArgs: [userId, startOfDay.toIso8601String(), endOfDay.toIso8601String()],
      orderBy: 'startTime ASC',
    );

    return maps.map((map) => ScheduleModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<void> updateSchedule(ScheduleModel schedule) async {
    await _database!.update(
      'schedules',
      schedule.toMap(),
      where: 'id = ?',
      whereArgs: [schedule.id],
    );
  }

  static Future<void> deleteSchedule(String scheduleId) async {
    await _database!.delete(
      'schedules',
      where: 'id = ?',
      whereArgs: [scheduleId],
    );
  }

  // Task operations
  static Future<void> insertTask(TaskModel task) async {
    await _database!.insert(
      'tasks',
      task.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<TaskModel>> getTasks(String userId) async {
    final maps = await _database!.query(
      'tasks',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'dueDate ASC',
    );

    return maps.map((map) => TaskModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<List<TaskModel>> getTasksByStatus(String userId, bool isCompleted) async {
    final maps = await _database!.query(
      'tasks',
      where: 'userId = ? AND isCompleted = ?',
      whereArgs: [userId, isCompleted ? 1 : 0],
      orderBy: 'dueDate ASC',
    );

    return maps.map((map) => TaskModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<void> updateTask(TaskModel task) async {
    await _database!.update(
      'tasks',
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  static Future<void> deleteTask(String taskId) async {
    await _database!.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [taskId],
    );
  }

  // Resource operations
  static Future<void> insertResource(ResourceModel resource) async {
    await _database!.insert(
      'resources',
      resource.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<ResourceModel>> getResources(String userId) async {
    final maps = await _database!.query(
      'resources',
      where: 'userId = ?',
      whereArgs: [userId],
      orderBy: 'createdAt DESC',
    );

    return maps.map((map) => ResourceModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<List<ResourceModel>> getFavoriteResources(String userId) async {
    final maps = await _database!.query(
      'resources',
      where: 'userId = ? AND isFavorite = ?',
      whereArgs: [userId, 1],
      orderBy: 'createdAt DESC',
    );

    return maps.map((map) => ResourceModel.fromMap(map, map['id'] as String)).toList();
  }

  static Future<void> updateResource(ResourceModel resource) async {
    await _database!.update(
      'resources',
      resource.toMap(),
      where: 'id = ?',
      whereArgs: [resource.id],
    );
  }

  static Future<void> deleteResource(String resourceId) async {
    await _database!.delete(
      'resources',
      where: 'id = ?',
      whereArgs: [resourceId],
    );
  }

  // Utility operations
  static Future<void> clearAllData() async {
    await _database!.delete('resources');
    await _database!.delete('tasks');
    await _database!.delete('schedules');
    await _database!.delete('users');
  }

  static Future<int> getDatabaseSize() async {
    final result = await _database!.rawQuery('PRAGMA page_count');
    final pageCount = result.first['page_count'] as int;
    final result2 = await _database!.rawQuery('PRAGMA page_size');
    final pageSize = result2.first['page_size'] as int;
    return pageCount * pageSize;
  }

  static Future<void> close() async {
    await _database?.close();
    _database = null;
  }
} 