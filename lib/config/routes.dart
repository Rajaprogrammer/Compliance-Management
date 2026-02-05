// lib/config/routes.dart
// App Navigation Routes

class AppRoutes {
  // Prevent instantiation
  AppRoutes._();

  // ============================================
  // Auth Routes
  // ============================================
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';

  // ============================================
  // Main Routes
  // ============================================
  static const String home = '/home';
  static const String dashboard = '/dashboard';

  // ============================================
  // Task Routes
  // ============================================
  static const String tasks = '/tasks';
  static const String taskDetail = '/task-detail';
  static const String createTask = '/create-task';
  static const String editTask = '/edit-task';

  // ============================================
  // Calendar Routes
  // ============================================
  static const String calendar = '/calendar';

  // ============================================
  // Client Routes
  // ============================================
  static const String clients = '/clients';
  static const String clientDetail = '/client-detail';
  static const String createClient = '/create-client';
  static const String editClient = '/edit-client';

  // ============================================
  // Import/Export Routes
  // ============================================
  static const String importExport = '/import-export';

  // ============================================
  // Drafting Routes
  // ============================================
  static const String draftingStudio = '/drafting-studio';

  // ============================================
  // Admin Routes
  // ============================================
  static const String team = '/team';
  static const String settings = '/settings';
  static const String auditLogs = '/audit-logs';

  // ============================================
  // Profile Routes
  // ============================================
  static const String profile = '/profile';
  static const String changePassword = '/change-password';
}