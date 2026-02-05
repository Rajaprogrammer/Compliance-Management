// lib/models/attachment_model.dart
// Attachment data model

class AttachmentModel {
  final String? type; // CHALLAN, RETURN, ACK, OTHER
  final String? fileName;
  final String? driveFileId;
  final String? driveWebViewLink;
  final String? mimeType;
  final int? size;
  final DateTime? uploadedAt;
  final String? uploadedBy;

  AttachmentModel({
    this.type,
    this.fileName,
    this.driveFileId,
    this.driveWebViewLink,
    this.mimeType,
    this.size,
    this.uploadedAt,
    this.uploadedBy,
  });

  // ============================================
  // Factory Constructors
  // ============================================

  /// Create from Map
  factory AttachmentModel.fromMap(Map<String, dynamic> map) {
    return AttachmentModel(
      type: map['type'],
      fileName: map['fileName'],
      driveFileId: map['driveFileId'],
      driveWebViewLink: map['driveWebViewLink'],
      mimeType: map['mimeType'],
      size: map['size'],
      uploadedAt: _parseDateTime(map['uploadedAt']),
      uploadedBy: map['uploadedBy'],
    );
  }

  // ============================================
  // Serialization
  // ============================================

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'fileName': fileName,
      'driveFileId': driveFileId,
      'driveWebViewLink': driveWebViewLink,
      'mimeType': mimeType,
      'size': size,
      'uploadedAt': uploadedAt?.toIso8601String(),
      'uploadedBy': uploadedBy,
    };
  }

  // ============================================
  // Computed Properties
  // ============================================

  /// Get file extension
  String? get extension {
    if (fileName == null) return null;
    final parts = fileName!.split('.');
    if (parts.length > 1) return parts.last.toLowerCase();
    return null;
  }

  /// Get formatted file size
  String get formattedSize {
    if (size == null) return '-';
    if (size! < 1024) return '$size B';
    if (size! < 1024 * 1024) return '${(size! / 1024).toStringAsFixed(1)} KB';
    return '${(size! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  /// Get type label
  String get typeLabel {
    switch (type?.toUpperCase()) {
      case 'CHALLAN':
        return 'Challan';
      case 'RETURN':
        return 'Return';
      case 'ACK':
        return 'Acknowledgement';
      default:
        return 'Other';
    }
  }

  /// Get file icon based on extension/mime type
  String get fileIcon {
    final ext = extension?.toLowerCase();
    switch (ext) {
      case 'pdf':
        return '📄';
      case 'doc':
      case 'docx':
        return '📝';
      case 'xls':
      case 'xlsx':
        return '📊';
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return '🖼️';
      case 'zip':
      case 'rar':
        return '📦';
      default:
        return '📎';
    }
  }

  /// Check if attachment has valid link
  bool get hasValidLink =>
      driveWebViewLink != null && driveWebViewLink!.isNotEmpty;

  // ============================================
  // Copy With
  // ============================================

  AttachmentModel copyWith({
    String? type,
    String? fileName,
    String? driveFileId,
    String? driveWebViewLink,
    String? mimeType,
    int? size,
    DateTime? uploadedAt,
    String? uploadedBy,
  }) {
    return AttachmentModel(
      type: type ?? this.type,
      fileName: fileName ?? this.fileName,
      driveFileId: driveFileId ?? this.driveFileId,
      driveWebViewLink: driveWebViewLink ?? this.driveWebViewLink,
      mimeType: mimeType ?? this.mimeType,
      size: size ?? this.size,
      uploadedAt: uploadedAt ?? this.uploadedAt,
      uploadedBy: uploadedBy ?? this.uploadedBy,
    );
  }

  // ============================================
  // Private Helpers
  // ============================================

  static DateTime? _parseDateTime(dynamic value) {
    if (value == null) return null;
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
    return other is AttachmentModel && other.driveFileId == driveFileId;
  }

  @override
  int get hashCode => driveFileId.hashCode;

  @override
  String toString() {
    return 'AttachmentModel(type: $type, fileName: $fileName)';
  }
}