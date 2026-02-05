// lib/services/api_service.dart
// HTTP API Service for Netlify Functions

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../config/api_config.dart';

class ApiService {
  late final Dio _dio;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiConfig.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
      },
    ));

    // Add interceptor for logging (debug only)
    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      error: true,
    ));
  }

  // ============================================
  // Auth Helper
  // ============================================

  /// Get Firebase auth token
  Future<String?> _getToken() async {
    return await _auth.currentUser?.getIdToken();
  }

  /// Get auth headers
  Future<Map<String, String>> _getAuthHeaders() async {
    final token = await _getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // ============================================
  // Generic HTTP Methods
  // ============================================

  /// POST request
  Future<ApiResponse> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    try {
      final headers = await _getAuthHeaders();
      final response = await _dio.post(
        endpoint,
        data: jsonEncode(body),
        options: Options(headers: headers),
      );
      return ApiResponse.fromDioResponse(response);
    } on DioException catch (e) {
      return ApiResponse.fromDioError(e);
    } catch (e) {
      return ApiResponse(
        ok: false,
        error: e.toString(),
        statusCode: 0,
      );
    }
  }

  /// POST with FormData (for file uploads)
  Future<ApiResponse> postFormData(
    String endpoint,
    FormData formData,
  ) async {
    try {
      final token = await _getToken();
      final response = await _dio.post(
        endpoint,
        data: formData,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      return ApiResponse.fromDioResponse(response);
    } on DioException catch (e) {
      return ApiResponse.fromDioError(e);
    } catch (e) {
      return ApiResponse(
        ok: false,
        error: e.toString(),
        statusCode: 0,
      );
    }
  }

  // ============================================
  // Task Endpoints
  // ============================================

  /// Create single task
  Future<ApiResponse> createTask(Map<String, dynamic> taskData) {
    return post(ApiConfig.tasksCreateOne, taskData);
  }

  /// Update task status
  Future<ApiResponse> updateTaskStatus({
    required String taskId,
    required String newStatus,
    String? statusNote,
    String? delayReason,
    String? delayNotes,
  }) {
    return post(ApiConfig.tasksUpdateStatus, {
      'taskId': taskId,
      'newStatus': newStatus,
      'statusNote': statusNote,
      'delayReason': delayReason,
      'delayNotes': delayNotes,
    });
  }

  /// Update task details
  Future<ApiResponse> updateTask({
    required String taskId,
    required Map<String, dynamic> updates,
    bool applyToSeries = false,
  }) {
    return post(ApiConfig.tasksUpdateTask, {
      'taskId': taskId,
      'applyToSeries': applyToSeries,
      ...updates,
    });
  }

  /// Delete task
  Future<ApiResponse> deleteTask({
    required String taskId,
    bool applyToSeries = false,
  }) {
    return post(ApiConfig.tasksDelete, {
      'taskId': taskId,
      'applyToSeries': applyToSeries,
    });
  }

  /// Upload attachment
  Future<ApiResponse> uploadAttachment({
    required String taskId,
    required String type,
    required File file,
  }) async {
    final formData = FormData.fromMap({
      'taskId': taskId,
      'type': type,
      'file': await MultipartFile.fromFile(
        file.path,
        filename: file.path.split('/').last,
      ),
    });
    return postFormData(ApiConfig.tasksUploadAttachment, formData);
  }

  // ============================================
  // Series Endpoints
  // ============================================

  /// Rebuild series
  Future<ApiResponse> rebuildSeries({
    required String seriesId,
    required int addCount,
  }) {
    return post(ApiConfig.seriesRebuild, {
      'seriesId': seriesId,
      'addCount': addCount,
    });
  }

  /// Reassign series
  Future<ApiResponse> reassignSeries({
    required String seriesId,
    required String assignedToEmail,
  }) {
    return post(ApiConfig.seriesReassign, {
      'seriesId': seriesId,
      'assignedToEmail': assignedToEmail,
    });
  }

  // ============================================
  // Client Endpoints
  // ============================================

  /// Create client
  Future<ApiResponse> createClient(Map<String, dynamic> clientData) {
    return post(ApiConfig.clientsCreate, clientData);
  }

  // ============================================
  // User Endpoints
  // ============================================

  /// List users
  Future<ApiResponse> listUsers() {
    return post(ApiConfig.usersList, {});
  }

  /// Set user role
  Future<ApiResponse> setUserRole({
    required String uid,
    required String role,
    bool active = true,
  }) {
    return post(ApiConfig.usersSetRole, {
      'uid': uid,
      'role': role,
      'active': active,
    });
  }

  /// Set user manager
  Future<ApiResponse> setUserManager({
    required String uid,
    required String managerEmail,
  }) {
    return post(ApiConfig.usersSetManager, {
      'uid': uid,
      'managerEmail': managerEmail,
    });
  }

  // ============================================
  // Settings Endpoints
  // ============================================

  /// Get settings
  Future<ApiResponse> getSettings() {
    return post(ApiConfig.settingsGet, {});
  }

  /// Update settings
  Future<ApiResponse> updateSettings(Map<String, dynamic> settings) {
    return post(ApiConfig.settingsUpdate, settings);
  }

  /// Get calendar settings
  Future<ApiResponse> getCalendarSettings() {
    return post(ApiConfig.settingsCalendarGet, {});
  }

  /// Update calendar settings
  Future<ApiResponse> updateCalendarSettings({
    required int startHH,
    required int endHH,
    required String timeZone,
  }) {
    return post(ApiConfig.settingsCalendarUpdate, {
      'startHH': startHH,
      'endHH': endHH,
      'timeZone': timeZone,
    });
  }

  // ============================================
  // Export Endpoints
  // ============================================

  /// Quick export
  Future<ApiResponse> quickExport(String mode) {
    return post(ApiConfig.exportsQuickXlsx, {'mode': mode});
  }

  /// Firm range export
  Future<ApiResponse> firmRangeExport({
    required String fromDmy,
    required String toDmy,
    bool includeAudit = true,
  }) {
    return post(ApiConfig.exportsFirmRange, {
      'fromDmy': fromDmy,
      'toDmy': toDmy,
      'includeAudit': includeAudit,
    });
  }

  /// Get import template
  Future<ApiResponse> getImportTemplate() {
    return post(ApiConfig.exportsTemplate, {});
  }
}

// ============================================
// API Response Model
// ============================================

class ApiResponse {
  final bool ok;
  final dynamic data;
  final String? error;
  final int statusCode;

  ApiResponse({
    required this.ok,
    this.data,
    this.error,
    required this.statusCode,
  });

  factory ApiResponse.fromDioResponse(Response response) {
    final data = response.data;
    bool ok = false;

    if (data is Map) {
      ok = data['ok'] == true || response.statusCode == 200;
    } else {
      ok = response.statusCode == 200;
    }

    return ApiResponse(
      ok: ok,
      data: data,
      error: data is Map ? data['error'] : null,
      statusCode: response.statusCode ?? 0,
    );
  }

  factory ApiResponse.fromDioError(DioException e) {
    String errorMessage;
    int statusCode = 0;

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        errorMessage = 'Connection timeout. Please check your internet.';
        break;
      case DioExceptionType.receiveTimeout:
        errorMessage = 'Server took too long to respond.';
        break;
      case DioExceptionType.badResponse:
        statusCode = e.response?.statusCode ?? 0;
        final data = e.response?.data;
        if (data is Map && data['error'] != null) {
          errorMessage = data['error'];
        } else {
          errorMessage = 'Server error: $statusCode';
        }
        break;
      case DioExceptionType.cancel:
        errorMessage = 'Request cancelled.';
        break;
      default:
        errorMessage = e.message ?? 'Network error occurred.';
    }

    return ApiResponse(
      ok: false,
      error: errorMessage,
      statusCode: statusCode,
    );
  }

  /// Get data as Map
  Map<String, dynamic>? get dataAsMap {
    if (data is Map<String, dynamic>) return data;
    return null;
  }

  /// Get list from data
  List<dynamic>? getList(String key) {
    if (data is Map && data[key] is List) {
      return data[key];
    }
    return null;
  }

  /// Get value from data
  T? getValue<T>(String key) {
    if (data is Map && data[key] is T) {
      return data[key];
    }
    return null;
  }

  @override
  String toString() {
    return 'ApiResponse(ok: $ok, statusCode: $statusCode, error: $error)';
  }
}