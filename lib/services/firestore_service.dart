// lib/services/firestore_service.dart
// Firestore Database Service

import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';
import '../models/client_model.dart';
import '../models/user_model.dart';
import '../models/audit_log_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ============================================
  // Collection References
  // ============================================

  CollectionReference<Map<String, dynamic>> get _tasksRef =>
      _db.collection('tasks');

  CollectionReference<Map<String, dynamic>> get _clientsRef =>
      _db.collection('clients');

  CollectionReference<Map<String, dynamic>> get _usersRef =>
      _db.collection('users');

  CollectionReference<Map<String, dynamic>> get _auditLogsRef =>
      _db.collection('auditLogs');

  CollectionReference<Map<String, dynamic>> get _settingsRef =>
      _db.collection('settings');

  // ============================================
  // Task Methods
  // ============================================

  /// Get all tasks stream (for Partners)
  Stream<List<TaskModel>> getAllTasksStream() {
    return _tasksRef.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList());
  }

  /// Get tasks for specific user stream (for Workers)
  Stream<List<TaskModel>> getTasksForUserStream(String uid) {
    return _tasksRef
        .where('assignedToUid', isEqualTo: uid)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList());
  }

  /// Get single task stream
  Stream<TaskModel?> getTaskStream(String taskId) {
    return _tasksRef.doc(taskId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return TaskModel.fromFirestore(doc);
    });
  }

  /// Get single task
  Future<TaskModel?> getTask(String taskId) async {
    final doc = await _tasksRef.doc(taskId).get();
    if (!doc.exists) return null;
    return TaskModel.fromFirestore(doc);
  }

  /// Get tasks by client
  Future<List<TaskModel>> getTasksByClient(String clientId) async {
    final snapshot =
        await _tasksRef.where('clientId', isEqualTo: clientId).get();
    return snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList();
  }

  /// Get tasks by series
  Future<List<TaskModel>> getTasksBySeries(String seriesId) async {
    final snapshot =
        await _tasksRef.where('seriesId', isEqualTo: seriesId).get();
    return snapshot.docs.map((doc) => TaskModel.fromFirestore(doc)).toList();
  }

  /// Update task locally (for email flags, etc.)
  Future<void> updateTaskLocal(String taskId, Map<String, dynamic> data) async {
    await _tasksRef.doc(taskId).update({
      ...data,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // ============================================
  // Client Methods
  // ============================================

  /// Get all clients stream
  Stream<List<ClientModel>> getAllClientsStream() {
    return _clientsRef.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => ClientModel.fromFirestore(doc)).toList());
  }

  /// Get single client stream
  Stream<ClientModel?> getClientStream(String clientId) {
    return _clientsRef.doc(clientId).snapshots().map((doc) {
      if (!doc.exists) return null;
      return ClientModel.fromFirestore(doc);
    });
  }

  /// Get single client
  Future<ClientModel?> getClient(String clientId) async {
    final doc = await _clientsRef.doc(clientId).get();
    if (!doc.exists) return null;
    return ClientModel.fromFirestore(doc);
  }

  /// Get client by name
  Future<ClientModel?> getClientByName(String name) async {
    final snapshot =
        await _clientsRef.where('name', isEqualTo: name).limit(1).get();
    if (snapshot.docs.isEmpty) return null;
    return ClientModel.fromFirestore(snapshot.docs.first);
  }

  // ============================================
  // User Methods
  // ============================================

  /// Get all users stream
  Stream<List<UserModel>> getAllUsersStream() {
    return _usersRef.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList());
  }

  /// Get single user stream
  Stream<UserModel?> getUserStream(String uid) {
    return _usersRef.doc(uid).snapshots().map((doc) {
      if (!doc.exists) return null;
      return UserModel.fromFirestore(doc);
    });
  }

  /// Get single user
  Future<UserModel?> getUser(String uid) async {
    final doc = await _usersRef.doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromFirestore(doc);
  }

  /// Get user by email
  Future<UserModel?> getUserByEmail(String email) async {
    final snapshot = await _usersRef
        .where('emailLower', isEqualTo: email.toLowerCase())
        .limit(1)
        .get();
    if (snapshot.docs.isEmpty) return null;
    return UserModel.fromFirestore(snapshot.docs.first);
  }

  /// Get active workers (for assignment dropdowns)
  Future<List<UserModel>> getActiveWorkers() async {
    final snapshot = await _usersRef.where('active', isEqualTo: true).get();
    return snapshot.docs.map((doc) => UserModel.fromFirestore(doc)).toList();
  }

  // ============================================
  // Audit Log Methods
  // ============================================

  /// Get audit logs stream (latest 50)
  Stream<List<AuditLogModel>> getAuditLogsStream({int limit = 50}) {
    return _auditLogsRef
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => AuditLogModel.fromFirestore(doc))
            .toList());
  }

  /// Get audit logs for task
  Future<List<AuditLogModel>> getAuditLogsForTask(String taskId) async {
    final snapshot = await _auditLogsRef
        .where('taskId', isEqualTo: taskId)
        .orderBy('timestamp', descending: true)
        .get();
    return snapshot.docs
        .map((doc) => AuditLogModel.fromFirestore(doc))
        .toList();
  }

  // ============================================
  // Settings Methods
  // ============================================

  /// Get notifications settings
  Future<Map<String, dynamic>?> getNotificationSettings() async {
    final doc = await _settingsRef.doc('notifications').get();
    if (!doc.exists) return null;
    return doc.data();
  }

  /// Get calendar settings
  Future<Map<String, dynamic>?> getCalendarSettings() async {
    final doc = await _settingsRef.doc('calendar').get();
    if (!doc.exists) return null;
    return doc.data();
  }

  // ============================================
  // Batch Operations
  // ============================================

  /// Run batch write
  Future<void> runBatch(
      void Function(WriteBatch batch) operations) async {
    final batch = _db.batch();
    operations(batch);
    await batch.commit();
  }

  /// Run transaction
  Future<T> runTransaction<T>(
      Future<T> Function(Transaction transaction) operations) async {
    return await _db.runTransaction(operations);
  }
}