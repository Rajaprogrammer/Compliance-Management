// lib/models/audit_log_model.dart
// Audit log data model

import 'package:cloud_firestore/cloud_firestore.dart';

class AuditLogModel {
  final String id;
  final String action;
  final String? taskId;
  final String? actorEmail;
  final String? actorUid;
  final Map<String, dynamic>? details;
  final DateTime? timestamp;

  AuditLogModel({
    required this.id,
    required this.action,
    this.taskId,
    this.actorEmail,
    this.actorUid,
    this.details,
    this.timestamp,
  });

  // ============================================
  // Factory Constructors
  // ============================================

  /// Create from Firestore document
  factory AuditLogModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return AuditLogModel.fromMap(data, doc.id);
  }

  /// Create from Map
  factory AuditLogModel.fromMap(Map<String, dynamic> map, String id) {
    return AuditLogModel(
      id: id,
      action: map['action'] ?? '',
      taskId: map['taskId'],
      actorEmail: map['actorEmail'],
      actorUid: map['actorUid'],
      details: map['details'] as Map<String, dynamic>?,
      timestamp: _parseTimestamp(map['timestamp']),
    );
  }

  // ============================================
  // Serialization
  // ============================================

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'action': action,
      'taskId': taskId,
      'actorEmail': actorEmail,
      'actorUid': actorUid,
      'details': details,
      'timestamp': FieldValue.serverTimestamp(),
    };
  }

  // ============================================
  // Computed Properties
  // ============================================

  /// Get formatted timestamp
  String get formattedTimestamp {
    if (timestamp == null) return '-';
    return '${timestamp!.day}/${timestamp!.month}/${timestamp!.year} '
        '${timestamp!.hour.toString().padLeft(2, '0')}:'
        '${timestamp!.minute.toString().padLeft(2, '0')}';
  }

  /// Get action icon
  String get actionIcon {
    switch (action.toUpperCase()) {
      case 'CREATE':
      case 'TASK_CREATED':
        return '➕';
      case 'UPDATE':
      case 'STATUS_CHANGED':
        return '✏️';
      case 'DELETE':
      case 'TASK_DELETED':
        return '🗑️';
      case 'COMPLETE':
      case 'COMPLETED':
        return '✅';
      case 'ASSIGN':
      case 'REASSIGNED':
        return '👤';
      case 'MAIL_SENT':
        return '📧';
      case 'ATTACHMENT_ADDED':
        return '📎';
      default:
        return '📝';
    }
  }

  /// Get action label
  String get actionLabel {
    switch (action.toUpperCase()) {
      case 'CREATE':
      case 'TASK_CREATED':
        return 'Task Created';
      case 'UPDATE':
        return 'Task Updated';
      case 'STATUS_CHANGED':
        return 'Status Changed';
      case 'DELETE':
      case 'TASK_DELETED':
        return 'Task Deleted';
      case 'COMPLETE':
      case 'COMPLETED':
        return 'Task Completed';
      case 'ASSIGN':
      case 'REASSIGNED':
        return 'Task Reassigned';
      case 'MAIL_SENT':
        return 'Mail Sent';
      case 'ATTACHMENT_ADDED':
        return 'Attachment Added';
      default:
        return action;
    }
  }

  // ============================================
  // Private Helpers
  // ============================================

  static DateTime? _parseTimestamp(dynamic value) {
    if (value == null) return null;
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);
    return null;
  }

  // ============================================
  // Equality
  // ============================================

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is AuditLogModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'AuditLogModel(id: $id, action: $action, taskId: $taskId)';
  }
}