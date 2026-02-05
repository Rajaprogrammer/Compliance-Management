// lib/config/constants.dart
// App-wide Constants

class AppConstants {
  // Prevent instantiation
  AppConstants._();

  // ============================================
  // App Info
  // ============================================
  static const String appName = 'Compliance Management';
  static const String appTagline = 'Tasks • Calendar • Mail Automation';
  static const String appVersion = '1.0.0';

  // ============================================
  // Timezone
  // ============================================
  static const String timeZone = 'Asia/Kolkata';
  static const String timeZoneAbbr = 'IST';
  static const Duration timeZoneOffset = Duration(hours: 5, minutes: 30);

  // ============================================
  // Date Formats
  // ============================================
  static const String dateFormatDisplay = 'dd MMM yyyy';
  static const String dateFormatInput = 'dd-MM-yyyy';
  static const String dateFormatApi = 'yyyy-MM-dd';
  static const String dateTimeFormat = 'dd MMM yyyy, hh:mm a';

  // ============================================
  // Task Statuses
  // ============================================
  static const List<String> taskStatuses = [
    'PENDING',
    'IN_PROGRESS',
    'CLIENT_PENDING',
    'APPROVAL_PENDING',
    'COMPLETED',
  ];

  static const List<String> taskStatusesWorker = [
    'PENDING',
    'IN_PROGRESS',
    'CLIENT_PENDING',
    'APPROVAL_PENDING',
  ];

  static const Map<String, String> taskStatusLabels = {
    'PENDING': 'Pending',
    'IN_PROGRESS': 'In Progress',
    'CLIENT_PENDING': 'Client Pending',
    'APPROVAL_PENDING': 'Approval Pending',
    'COMPLETED': 'Completed',
  };

  // ============================================
  // Categories
  // ============================================
  static const List<String> categories = [
    'GST',
    'TDS',
    'INCOME_TAX',
    'ROC',
    'ACCOUNTING',
    'AUDIT',
    'OTHER',
  ];

  static const Map<String, String> categoryLabels = {
    'GST': 'GST',
    'TDS': 'TDS',
    'INCOME_TAX': 'Income Tax',
    'ROC': 'ROC',
    'ACCOUNTING': 'Accounting',
    'AUDIT': 'Audit',
    'OTHER': 'Other',
  };

  // ============================================
  // Task Types
  // ============================================
  static const List<String> taskTypes = [
    'FILING',
    'REVIEW',
    'PAYMENT',
    'FOLLOW_UP',
    'CLIENT_PENDING',
    'OTHER',
  ];

  // ============================================
  // Recurrence Types
  // ============================================
  static const List<String> recurrenceTypes = [
    'AD_HOC',
    'DAILY',
    'WEEKLY',
    'BIWEEKLY',
    'MONTHLY',
    'BIMONTHLY',
    'QUARTERLY',
    'HALF_YEARLY',
    'YEARLY',
  ];

  static const Map<String, String> recurrenceLabels = {
    'AD_HOC': 'Ad-hoc (One-time)',
    'DAILY': 'Daily',
    'WEEKLY': 'Weekly',
    'BIWEEKLY': 'Bi-weekly',
    'MONTHLY': 'Monthly',
    'BIMONTHLY': 'Bi-monthly',
    'QUARTERLY': 'Quarterly',
    'HALF_YEARLY': 'Half-yearly',
    'YEARLY': 'Yearly',
  };

  // ============================================
  // User Roles
  // ============================================
  static const List<String> userRoles = [
    'PARTNER',
    'MANAGER',
    'WORKER',
  ];

  static const Map<String, String> userRoleLabels = {
    'PARTNER': 'Partner',
    'MANAGER': 'Manager',
    'WORKER': 'Worker',
  };

  // ============================================
  // Delay Reasons
  // ============================================
  static const List<String> delayReasons = [
    'CLIENT_DELAY',
    'INTERNAL_DELAY',
  ];

  static const Map<String, String> delayReasonLabels = {
    'CLIENT_DELAY': 'Client Delay',
    'INTERNAL_DELAY': 'Internal Delay',
  };

  // ============================================
  // Attachment Types
  // ============================================
  static const List<String> attachmentTypes = [
    'CHALLAN',
    'RETURN',
    'ACK',
    'OTHER',
  ];

  // ============================================
  // Export Modes
  // ============================================
  static const Map<String, String> exportModes = {
    'NEXT_7': 'Next 7 days',
    'NEXT_15': 'Next 15 days',
    'NEXT_30': 'Next 30 days',
    'OVERDUE': 'Overdue',
    'APPROVAL_PENDING': 'Approval Pending',
  };

  // ============================================
  // Template Variables (for Drafting Studio)
  // ============================================
  static const List<Map<String, String>> templateVariables = [
    {
      'name': 'Client Name',
      'key': '{{clientName}}',
      'description': 'Name of the client',
    },
    {
      'name': 'Task Title',
      'key': '{{taskTitle}}',
      'description': 'Title of the task',
    },
    {
      'name': 'Start Date',
      'key': '{{startDate}}',
      'description': 'Task start date (DD-MM-YYYY)',
    },
    {
      'name': 'Due Date',
      'key': '{{dueDate}}',
      'description': 'Task due date (DD-MM-YYYY)',
    },
    {
      'name': 'Add to Calendar URL',
      'key': '{{addToCalendarUrl}}',
      'description': 'Google Calendar link for client',
    },
    {
      'name': 'Completed At',
      'key': '{{completedAt}}',
      'description': 'Completion timestamp (IST)',
    },
  ];

  // ============================================
  // Filter Modes
  // ============================================
  static const Map<String, String> filterModes = {
    'ALL': 'All Tasks',
    'NEEDS_ACTION': 'Needs Action (Overdue + Due Soon)',
    'APPROVAL': 'Approval Pending',
  };

  // ============================================
  // Pagination
  // ============================================
  static const int defaultPageSize = 20;
  static const int auditLogsLimit = 50;
  static const int sidebarTasksLimit = 30;

  // ============================================
  // Default Values
  // ============================================
  static const int defaultTriggerDays = 15;
  static const int defaultNeedActionDays = 7;
  static const int defaultDailyWindowDays = 30;
  static const int defaultCalendarStartHour = 10;
  static const int defaultCalendarEndHour = 12;

  // ============================================
  // Validation
  // ============================================
  static const int minPasswordLength = 6;
  static const int maxTitleLength = 200;
  static const int maxNotesLength = 1000;

  // ============================================
  // Days of Week
  // ============================================
  static const List<String> daysOfWeek = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  // ============================================
  // Months
  // ============================================
  static const List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
}