// lib/models/task_model.dart
// Task data model

import 'package:cloud_firestore/cloud_firestore.dart';
import 'attachment_model.dart';

class TaskModel {
  final String id;
  final String? clientId;
  final String? clientName;
  final String? clientEmail;
  
  final String title;
  final String? category;
  final String? type;
  final String status;
  
  final String? dueDateYmd;
  final String? startDateYmd;
  final int triggerDaysBefore;
  
  final String? recurrence;
  final String? seriesId;
  final int? occurrenceIndex;
  final int? occurrenceTotal;
  
  final String? assignedToEmail;
  final String? assignedToUid;
  
  final String? statusNote;
  final String? delayReason;
  final String? delayNotes;
  
  final List<String>? clientToEmails;
  final List<String>? clientCcEmails;
  final List<String>? clientBccEmails;
  final bool ccAssigneeOnClientStart;
  final bool ccManagerOnClientStart;
  
  final String? clientStartSubject;
  final String? clientStartBody;
  final bool clientStartMailSent;
  
  final bool sendClientCompletionMail;
  final String? clientCompletionSubject;
  final String? clientCompletionBody;
  
  final String? calendarEventId;
  final String? calendarStartEventId;
  final String? calendarHtmlLink;
  
  final List<AttachmentModel> attachments;
  
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final DateTime? completedAt;
  final String? completedBy;

  TaskModel({
    required this.id,
    this.clientId,
    this.clientName,
    this.clientEmail,
    required this.title,
    this.category,
    this.type,
    this.status = 'PENDING',
    this.dueDateYmd,
    this.startDateYmd,
    this.triggerDaysBefore = 15,
    this.recurrence,
    this.seriesId,
    this.occurrenceIndex,
    this.occurrenceTotal,
    this.assignedToEmail,
    this.assignedToUid,
    this.statusNote,
    this.delayReason,
    this.delayNotes,
    this.clientToEmails,
    this.clientCcEmails,
    this.clientBccEmails,
    this.ccAssigneeOnClientStart = false,
    this.ccManagerOnClientStart = false,
    this.clientStartSubject,
    this.clientStartBody,
    this.clientStartMailSent = false,
    this.sendClientCompletionMail = true,
    this.clientCompletionSubject,
    this.clientCompletionBody,
    this.calendarEventId,
    this.calendarStartEventId,
    this.calendarHtmlLink,
    this.attachments = const [],
    this.createdAt,
    this.updatedAt,
    this.completedAt,
    this.completedBy,
  });

  // ============================================
  // Factory Constructors
  // ============================================

  /// Create from Firestore document
  factory TaskModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return TaskModel.fromMap(data, doc.id);
  }

  /// Create from Map
  factory TaskModel.fromMap(Map<String, dynamic> map, String id) {
    return TaskModel(
      id: id,
      clientId: map['clientId'],
      clientName: map['clientName'],
      clientEmail: map['clientEmail'],
      title: map['title'] ?? '',
      category: map['category'],
      type: map['type'],
      status: map['status'] ?? 'PENDING',
      dueDateYmd: map['dueDateYmd'],
      startDateYmd: map['startDateYmd'],
      triggerDaysBefore: map['triggerDaysBefore'] ?? 15,
      recurrence: map['recurrence'],
      seriesId: map['seriesId'],
      occurrenceIndex: map['occurrenceIndex'],
      occurrenceTotal: map['occurrenceTotal'],
      assignedToEmail: map['assignedToEmail'],
      assignedToUid: map['assignedToUid'],
      statusNote: map['statusNote'],
      delayReason: map['delayReason'],
      delayNotes: map['delayNotes'],
      clientToEmails: _parseStringList(map['clientToEmails']),
      clientCcEmails: _parseStringList(map['clientCcEmails']),
      clientBccEmails: _parseStringList(map['clientBccEmails']),
      ccAssigneeOnClientStart: map['ccAssigneeOnClientStart'] ?? false,
      ccManagerOnClientStart: map['ccManagerOnClientStart'] ?? false,
      clientStartSubject: map['clientStartSubject'],
      clientStartBody: map['clientStartBody'],
      clientStartMailSent: map['clientStartMailSent'] ?? false,
      sendClientCompletionMail: map['sendClientCompletionMail'] ?? true,
      clientCompletionSubject: map['clientCompletionSubject'],
      clientCompletionBody: map['clientCompletionBody'],
      calendarEventId: map['calendarEventId'],
      calendarStartEventId: map['calendarStartEventId'],
      calendarHtmlLink: map['calendarHtmlLink'],
      attachments: _parseAttachments(map['attachments']),
      createdAt: _parseTimestamp(map['createdAt']),
      updatedAt: _parseTimestamp(map['updatedAt']),
      completedAt: _parseTimestamp(map['completedAt']),
      completedBy: map['completedBy'],
    );
  }

  // ============================================
  // Serialization
  // ============================================

  /// Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'clientId': clientId,
      'clientName': clientName,
      'clientEmail': clientEmail,
      'title': title,
      'category': category,
      'type': type,
      'status': status,
      'dueDateYmd': dueDateYmd,
      'startDateYmd': startDateYmd,
      'triggerDaysBefore': triggerDaysBefore,
      'recurrence': recurrence,
      'seriesId': seriesId,
      'occurrenceIndex': occurrenceIndex,
      'occurrenceTotal': occurrenceTotal,
      'assignedToEmail': assignedToEmail,
      'assignedToUid': assignedToUid,
      'statusNote': statusNote,
      'delayReason': delayReason,
      'delayNotes': delayNotes,
      'clientToEmails': clientToEmails,
      'clientCcEmails': clientCcEmails,
      'clientBccEmails': clientBccEmails,
      'ccAssigneeOnClientStart': ccAssigneeOnClientStart,
      'ccManagerOnClientStart': ccManagerOnClientStart,
      'clientStartSubject': clientStartSubject,
      'clientStartBody': clientStartBody,
      'clientStartMailSent': clientStartMailSent,
      'sendClientCompletionMail': sendClientCompletionMail,
      'clientCompletionSubject': clientCompletionSubject,
      'clientCompletionBody': clientCompletionBody,
      'calendarEventId': calendarEventId,
      'calendarStartEventId': calendarStartEventId,
      'calendarHtmlLink': calendarHtmlLink,
      'attachments': attachments.map((a) => a.toMap()).toList(),
      'updatedAt': FieldValue.serverTimestamp(),
    };
  }

  // ============================================
  // Computed Properties
  // ============================================

  /// Check if task is completed
  bool get isCompleted => status.toUpperCase() == 'COMPLETED';

  /// Check if task is overdue
  bool get isOverdue {
    if (isCompleted || dueDateYmd == null) return false;
    final today = DateTime.now();
    final todayYmd = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return dueDateYmd!.compareTo(todayYmd) < 0;
  }

  /// Check if task is due today
  bool get isDueToday {
    if (dueDateYmd == null) return false;
    final today = DateTime.now();
    final todayYmd = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return dueDateYmd == todayYmd;
  }

  /// Check if task starts today
  bool get startsToday {
    if (startDateYmd == null) return false;
    final today = DateTime.now();
    final todayYmd = '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';
    return startDateYmd == todayYmd;
  }

  /// Get days until due (negative if overdue)
  int? get daysUntilDue {
    if (dueDateYmd == null) return null;
    try {
      final dueDate = DateTime.parse(dueDateYmd!);
      final today = DateTime.now();
      final todayOnly = DateTime(today.year, today.month, today.day);
      final dueOnly = DateTime(dueDate.year, dueDate.month, dueDate.day);
      return dueOnly.difference(todayOnly).inDays;
    } catch (_) {
      return null;
    }
  }

  /// Check if task belongs to a series
  bool get isSeries => seriesId != null && seriesId!.isNotEmpty;

  /// Get series label (e.g., "2 / 12")
  String get seriesLabel {
    if (!isSeries) return '-';
    return '${occurrenceIndex ?? '?'} / ${occurrenceTotal ?? '?'}';
  }

  /// Get alert type based on due date
  TaskAlert get alert {
    if (isCompleted) return TaskAlert.done;
    
    final days = daysUntilDue;
    if (days == null) return TaskAlert.ok;
    
    if (days < 0) return TaskAlert.overdue;
    if (days == 0) return TaskAlert.dueToday;
    if (days <= 3) {
      // Check if start date is in future (high alert)
      if (startDateYmd != null) {
        try {
          final startDate = DateTime.parse(startDateYmd!);
          final today = DateTime.now();
          final todayOnly = DateTime(today.year, today.month, today.day);
          final startOnly = DateTime(startDate.year, startDate.month, startDate.day);
          if (startOnly.isAfter(todayOnly)) return TaskAlert.highAlert;
        } catch (_) {}
      }
      return TaskAlert.dueSoon;
    }
    if (days <= 7) return TaskAlert.thisWeek;
    
    // Check if starts today
    if (startsToday) return TaskAlert.startToday;
    
    return TaskAlert.ok;
  }

  /// Get category label
  String get categoryLabel {
    final cat = category?.toUpperCase() ?? '';
    switch (cat) {
      case 'INCOME_TAX':
        return 'Income Tax';
      case 'GST':
      case 'TDS':
      case 'ROC':
        return cat;
      case 'ACCOUNTING':
        return 'Accounting';
      case 'AUDIT':
        return 'Audit';
      default:
        return 'Other';
    }
  }

  // ============================================
  // Copy With
  // ============================================

  TaskModel copyWith({
    String? id,
    String? clientId,
    String? clientName,
    String? clientEmail,
    String? title,
    String? category,
    String? type,
    String? status,
    String? dueDateYmd,
    String? startDateYmd,
    int? triggerDaysBefore,
    String? recurrence,
    String? seriesId,
    int? occurrenceIndex,
    int? occurrenceTotal,
    String? assignedToEmail,
    String? assignedToUid,
    String? statusNote,
    String? delayReason,
    String? delayNotes,
    List<String>? clientToEmails,
    List<String>? clientCcEmails,
    List<String>? clientBccEmails,
    bool? ccAssigneeOnClientStart,
    bool? ccManagerOnClientStart,
    String? clientStartSubject,
    String? clientStartBody,
    bool? clientStartMailSent,
    bool? sendClientCompletionMail,
    String? clientCompletionSubject,
    String? clientCompletionBody,
    String? calendarEventId,
    String? calendarStartEventId,
    String? calendarHtmlLink,
    List<AttachmentModel>? attachments,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? completedAt,
    String? completedBy,
  }) {
    return TaskModel(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      clientName: clientName ?? this.clientName,
      clientEmail: clientEmail ?? this.clientEmail,
      title: title ?? this.title,
      category: category ?? this.category,
      type: type ?? this.type,
      status: status ?? this.status,
      dueDateYmd: dueDateYmd ?? this.dueDateYmd,
      startDateYmd: startDateYmd ?? this.startDateYmd,
      triggerDaysBefore: triggerDaysBefore ?? this.triggerDaysBefore,
      recurrence: recurrence ?? this.recurrence,
      seriesId: seriesId ?? this.seriesId,
      occurrenceIndex: occurrenceIndex ?? this.occurrenceIndex,
      occurrenceTotal: occurrenceTotal ?? this.occurrenceTotal,
      assignedToEmail: assignedToEmail ?? this.assignedToEmail,
      assignedToUid: assignedToUid ?? this.assignedToUid,
      statusNote: statusNote ?? this.statusNote,
      delayReason: delayReason ?? this.delayReason,
      delayNotes: delayNotes ?? this.delayNotes,
      clientToEmails: clientToEmails ?? this.clientToEmails,
      clientCcEmails: clientCcEmails ?? this.clientCcEmails,
      clientBccEmails: clientBccEmails ?? this.clientBccEmails,
      ccAssigneeOnClientStart: ccAssigneeOnClientStart ?? this.ccAssigneeOnClientStart,
      ccManagerOnClientStart: ccManagerOnClientStart ?? this.ccManagerOnClientStart,
      clientStartSubject: clientStartSubject ?? this.clientStartSubject,
      clientStartBody: clientStartBody ?? this.clientStartBody,
      clientStartMailSent: clientStartMailSent ?? this.clientStartMailSent,
      sendClientCompletionMail: sendClientCompletionMail ?? this.sendClientCompletionMail,
      clientCompletionSubject: clientCompletionSubject ?? this.clientCompletionSubject,
      clientCompletionBody: clientCompletionBody ?? this.clientCompletionBody,
      calendarEventId: calendarEventId ?? this.calendarEventId,
      calendarStartEventId: calendarStartEventId ?? this.calendarStartEventId,
      calendarHtmlLink: calendarHtmlLink ?? this.calendarHtmlLink,
      attachments: attachments ?? this.attachments,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
      completedBy: completedBy ?? this.completedBy,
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

  static List<AttachmentModel> _parseAttachments(dynamic value) {
    if (value == null) return [];
    if (value is List) {
      return value
          .map((e) => AttachmentModel.fromMap(e as Map<String, dynamic>))
          .toList();
    }
    return [];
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
    return other is TaskModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;

  @override
  String toString() {
    return 'TaskModel(id: $id, title: $title, status: $status, due: $dueDateYmd)';
  }
}

// ============================================
// Task Alert Enum
// ============================================

enum TaskAlert {
  done,
  overdue,
  dueToday,
  highAlert,
  dueSoon,
  startToday,
  thisWeek,
  ok,
}

extension TaskAlertExtension on TaskAlert {
  String get label {
    switch (this) {
      case TaskAlert.done:
        return 'DONE';
      case TaskAlert.overdue:
        return 'OVERDUE';
      case TaskAlert.dueToday:
        return 'DUE TODAY';
      case TaskAlert.highAlert:
        return 'HIGH ALERT';
      case TaskAlert.dueSoon:
        return 'DUE SOON';
      case TaskAlert.startToday:
        return 'START TODAY';
      case TaskAlert.thisWeek:
        return 'THIS WEEK';
      case TaskAlert.ok:
        return 'OK';
    }
  }

  bool get isDanger {
    return this == TaskAlert.overdue ||
        this == TaskAlert.dueToday ||
        this == TaskAlert.highAlert;
  }

  bool get isWarning {
    return this == TaskAlert.dueSoon ||
        this == TaskAlert.startToday ||
        this == TaskAlert.thisWeek;
  }

  bool get isSuccess {
    return this == TaskAlert.done || this == TaskAlert.ok;
  }
}