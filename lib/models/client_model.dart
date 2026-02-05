// lib/models/client_model.dart
// Client data model

import 'package:cloud_firestore/cloud_firestore.dart';

class ClientModel {
  final String id;
  final String name;
  final String? primaryEmail;
  final List<String>? ccEmails;
  final List<String>? bccEmails;
  final String? pan;
  final String? gstin;
  final String? cin;
  final String? assessmentYear;
  final String? engagementType;
  final String? phone;
  final String? address;
  final String? notes;
  final bool active;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  ClientModel({
    required this.id,
    required this.name,
    this.primaryEmail,
    this.ccEmails,
    this.bccEmails,
    this.pan,
    this.gstin,
    this.cin,
    this.assessmentYear,
    this.engagementType,
    this.phone,
    this.address,
    this.notes,
    this.active = true,
    this.createdAt,
    this.updatedAt,
  });

  // ============================================
  // Factory Constructors
  // ============================================

  /// Create from Firestore document
  factory ClientModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return ClientModel.fromMap(data, doc.id);
  }

  /// Create from Map
  factory ClientModel.fromMap(Map<String, dynamic> map, String id) {
    return ClientModel(
      id: id,
      name: map['name'] ?? '',
      primaryEmail: map['primaryEmail'],
      ccEmails: _parseStringList(map['ccEmails']),
      bccEmails: _parseStringList(map['bccEmails']),
      pan: map['pan'],
      gstin: map['gstin'],
      cin: map['cin'],
      assessmentYear: map['assessmentYear'],
      engagementType: map['engagementType'],
      phone: map['phone'],
      address: map['address'],
      notes: map['notes'],
      active: map['active'] ?? true,
      createdAt: _parseTimestamp(map['createdAt']),
      updatedAt: _parseTimestamp(map['updatedAt']),
    );
  }

  // ============================================
  // Serialization
  // ============================================

  /// Convert to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'primaryEmail': primaryEmail,
      'ccEmails': ccEmails,
      'bccEmails': bccEmails,
      'pan': pan,
      'gstin': gstin,
      'cin': cin,
      'assessmentYear': assessmentYear,
      'engagementType': engagementType,
      'phone': phone,
      'address': address,
      'notes': notes,
      'active': active,
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  /// Convert to Map for creating new client
  Map<String, dynamic> toCreateMap() {
    return {
      ...toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  /// Convert to API request body
  Map<String, dynamic> toApiRequest() {
    return {
      'name': name,
      'primaryEmail': primaryEmail,
      'ccEmails': ccEmails,
      'bccEmails': bccEmails,
      'pan': pan,
      'gstin': gstin,
      'cin': cin,
      'assessmentYear': assessmentYear,
      'engagementType': engagementType,
    };
  }

  // ============================================
  // Computed Properties
  // ============================================

  /// Get all email addresses
  List<String> get allEmails {
    final emails = <String>[];
    if (primaryEmail != null && primaryEmail!.isNotEmpty) {
      emails.add(primaryEmail!);
    }
    if (ccEmails != null) {
      emails.addAll(ccEmails!);
    }
    if (bccEmails != null) {
      emails.addAll(bccEmails!);
    }
    return emails;
  }

  /// Get initials for avatar
  String get initials {
    if (name.isEmpty) return '?';
    final parts = name.split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name[0].toUpperCase();
  }

  /// Check if client has PAN
  bool get hasPan => pan != null && pan!.isNotEmpty;

  /// Check if client has GSTIN
  bool get hasGstin => gstin != null && gstin!.isNotEmpty;

  /// Check if client has CIN
  bool get hasCin => cin != null && cin!.isNotEmpty;

  // ============================================
  // Copy With
  // ============================================

  ClientModel copyWith({
    String? id,
    String? name,
    String? primaryEmail,
    List<String>? ccEmails,
    List<String>? bccEmails,
    String? pan,
    String? gstin,
    String? cin,
    String? assessmentYear,
    String? engagementType,
    String? phone,
    String? address,
    String? notes,
    bool? active,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ClientModel(
      id: id ?? this.id,
      name: name ?? this.name,
      primaryEmail: primaryEmail ?? this.primaryEmail,
      ccEmails: ccEmails ?? this.ccEmails,
      bccEmails: bccEmails ?? this.bccEmails,
      pan: pan ?? this.pan,
      gstin: gstin ?? this.gstin,
      cin: cin ?? this.cin,
      assessmentYear: assessmentYear ?? this.assessmentYear,
      engagementType: engagementType ?? this.engagementType,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      active: active ?? this.active,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // ============================================
  // Private Helpers
  // ============================================

  static List<String>? _parseStringList(dynamic value) {
    if (value == null) return null;
    if (value is List) return value.map((e) => e.toString()).toList();
    return null;
  }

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
    return other is ClientModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'ClientModel(id: $id, name: $name, email: $primaryEmail)';
  }
}