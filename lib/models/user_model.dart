// lib/models/user_model.dart
// User data model

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  final String? emailLower;
  final String? displayName;
  final String role; // PARTNER, MANAGER, WORKER
  final bool active;
  final String? managerEmail;
  final String? managerUid;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  UserModel({
    required this.uid,
    required this.email,
    this.emailLower,
    this.displayName,
    this.role = 'WORKER',
    this.active = true,
    this.managerEmail,
    this.managerUid,
    this.createdAt,
    this.updatedAt,
  });

  // ============================================
  // Factory Constructors
  // ============================================

  /// Create from Firestore document
  factory UserModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return UserModel.fromMap(data, doc.id);
  }

  /// Create from Map
  factory UserModel.fromMap(Map<String, dynamic> map, String uid) {
    return UserModel(
      uid: uid,
      email: map['email'] ?? '',
      emailLower: map['emailLower'],
      displayName: map['displayName'],
      role: map['role'] ?? 'WORKER',
      active: map['active'] ?? true,
      managerEmail: map['managerEmail'],
      managerUid: map['managerUid'],
      createdAt: _parseTimestamp(map['createdAt']),
      updatedAt: _parseTimestamp(map['updatedAt']),
    );
  }

  /// Create from API response
  factory UserModel.fromApiResponse(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      emailLower: map['emailLower'],
      displayName: map['displayName'],
      role: map['role'] ?? 'WORKER',
      active: map['active'] ?? true,
      managerEmail: map['managerEmail'],
      managerUid: map['managerUid'],
    );
  }

  // ============================================
  // Serialization
  // ============================================

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'emailLower': emailLower ?? email.toLowerCase(),
      'displayName': displayName,
      'role': role,
      'active': active,
      'managerEmail': managerEmail,
      'managerUid': managerUid,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  /// Convert to Map for creating new user
  Map<String, dynamic> toCreateMap() {
    return {
      'email': email,
      'emailLower': email.toLowerCase(),
      'displayName': displayName ?? email.split('@').first,
      'role': role,
      'active': active,
      'managerEmail': managerEmail,
      'managerUid': managerUid,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // ============================================
  // Helpers
  // ============================================

  /// Check if user is Partner
  bool get isPartner => role.toUpperCase() == 'PARTNER';

  /// Check if user is Manager
  bool get isManager => role.toUpperCase() == 'MANAGER';

  /// Check if user is Worker
  bool get isWorker => role.toUpperCase() == 'WORKER';

  /// Check if user can approve tasks
  bool get canApprove => isPartner;

  /// Check if user can manage team
  bool get canManageTeam => isPartner;

  /// Check if user can create tasks
  bool get canCreateTasks => isPartner || isManager;

  /// Check if user can delete tasks
  bool get canDeleteTasks => isPartner;

  /// Get display name or email prefix
  String get displayNameOrEmail => displayName ?? email.split('@').first;

  /// Get initials for avatar
  String get initials {
    final name = displayNameOrEmail;
    if (name.isEmpty) return '?';
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }

  // ============================================
  // Copy With
  // ============================================

  UserModel copyWith({
    String? uid,
    String? email,
    String? emailLower,
    String? displayName,
    String? role,
    bool? active,
    String? managerEmail,
    String? managerUid,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      email: email ?? this.email,
      emailLower: emailLower ?? this.emailLower,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      active: active ?? this.active,
      managerEmail: managerEmail ?? this.managerEmail,
      managerUid: managerUid ?? this.managerUid,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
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
    return other is UserModel && other.uid == uid;
  }

  @override
  int get hashCode => uid.hashCode;

  @override
  String toString() {
    return 'UserModel(uid: $uid, email: $email, role: $role, active: $active)';
  }
}