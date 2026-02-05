// lib/config/theme.dart
// Windows 11 Style Theme Configuration

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppTheme {
  // ============================================
  // Colors - Windows 11 Palette
  // ============================================
  
  // Primary
  static const Color primaryColor = Color(0xFF0078D4);
  static const Color primaryHover = Color(0xFF006CC1);
  static const Color primarySoft = Color(0x1A0078D4); // 10% opacity
  
  // Background
  static const Color backgroundLight = Color(0xFFF3F3F3);
  static const Color backgroundDark = Color(0xFF0F0F10);
  
  // Cards
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1A1A1C);
  static const Color cardGlass = Color(0xB3FFFFFF); // 70% opacity
  
  // Text
  static const Color textMainLight = Color(0xFF1B1B1B);
  static const Color textMainDark = Color(0xFFF4F4F5);
  static const Color textMutedLight = Color(0xFF5D5D5D);
  static const Color textMutedDark = Color(0xFFB6B6B6);
  
  // Borders
  static const Color borderLight = Color(0x0F000000); // 6% opacity
  static const Color borderDark = Color(0x1AFFFFFF); // 10% opacity
  
  // Status Colors
  static const Color danger = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
  static const Color success = Color(0xFF16A34A);
  static const Color info = Color(0xFF3B82F6);
  
  // Category Colors
  static const Map<String, Color> categoryColors = {
    'GST': Color(0xFF8B5CF6),      // Purple
    'TDS': Color(0xFFEC4899),      // Pink
    'INCOME_TAX': Color(0xFF10B981), // Emerald
    'ROC': Color(0xFFF59E0B),      // Amber
    'ACCOUNTING': Color(0xFF3B82F6), // Blue
    'AUDIT': Color(0xFF6366F1),    // Indigo
    'OTHER': Color(0xFF6B7280),    // Gray
  };
  
  // Status Colors
  static const Map<String, Color> statusColors = {
    'PENDING': Color(0xFF6B7280),        // Gray
    'IN_PROGRESS': Color(0xFF3B82F6),    // Blue
    'CLIENT_PENDING': Color(0xFFF59E0B), // Amber
    'APPROVAL_PENDING': Color(0xFF8B5CF6), // Purple
    'COMPLETED': Color(0xFF10B981),      // Green
  };

  // ============================================
  // Gradients
  // ============================================
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF0078D4), Color(0xFF5AA7FF), Color(0xFF64D2FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradientLight = LinearGradient(
    colors: [Color(0xFFF3F3F3), Color(0xFFE8E8E8)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const LinearGradient backgroundGradientDark = LinearGradient(
    colors: [Color(0xFF0F0F10), Color(0xFF1A1A1C)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // ============================================
  // Shadows
  // ============================================
  
  static List<BoxShadow> shadowSm = [
    BoxShadow(
      color: Colors.black.withOpacity(0.04),
      blurRadius: 4,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> shadowMd = [
    BoxShadow(
      color: Colors.black.withOpacity(0.06),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> shadowGlass = [
    BoxShadow(
      color: const Color(0xFF1F2687).withOpacity(0.07),
      blurRadius: 32,
      offset: const Offset(0, 8),
    ),
  ];

  // ============================================
  // Border Radius
  // ============================================
  
  static const double radiusSm = 6.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  
  static BorderRadius borderRadiusSm = BorderRadius.circular(radiusSm);
  static BorderRadius borderRadiusMd = BorderRadius.circular(radiusMd);
  static BorderRadius borderRadiusLg = BorderRadius.circular(radiusLg);
  static BorderRadius borderRadiusXl = BorderRadius.circular(radiusXl);

  // ============================================
  // Spacing
  // ============================================
  
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 12.0;
  static const double spacingLg = 16.0;
  static const double spacingXl = 24.0;
  static const double spacingXxl = 32.0;

  // ============================================
  // Light Theme
  // ============================================
  
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    
    // Color Scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.light,
      primary: primaryColor,
      error: danger,
    ),
    
    // Scaffold
    scaffoldBackgroundColor: backgroundLight,
    
    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: textMainLight,
        fontSize: 18,
        fontWeight: FontWeight.w800,
      ),
      iconTheme: IconThemeData(color: textMainLight),
      systemOverlayStyle: SystemUiOverlayStyle.dark,
    ),
    
    // Card
    cardTheme: CardTheme(
      elevation: 0,
      color: cardLight,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusLg,
        side: BorderSide(color: borderLight),
      ),
    ),
    
    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: BorderSide(color: borderLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: BorderSide(color: Colors.grey.shade200),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: const BorderSide(color: danger),
      ),
      labelStyle: const TextStyle(
        color: textMutedLight,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(
        color: textMutedLight.withOpacity(0.6),
        fontWeight: FontWeight.w500,
      ),
    ),
    
    // Elevated Button
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadiusMd,
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
    
    // Outlined Button
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: textMainLight,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadiusMd,
        ),
        side: BorderSide(color: borderLight),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
    
    // Text Button
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
    
    // Floating Action Button
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryColor,
      foregroundColor: Colors.white,
      elevation: 4,
    ),
    
    // Chip
    chipTheme: ChipThemeData(
      backgroundColor: Colors.grey.shade100,
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    
    // Bottom Navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: cardLight,
      selectedItemColor: primaryColor,
      unselectedItemColor: textMutedLight,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      selectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
      unselectedLabelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
    ),
    
    // Navigation Rail (for web/tablet)
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: cardLight,
      selectedIconTheme: const IconThemeData(color: primaryColor),
      unselectedIconTheme: IconThemeData(color: textMutedLight),
      selectedLabelTextStyle: const TextStyle(
        color: primaryColor,
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelTextStyle: TextStyle(
        color: textMutedLight,
        fontWeight: FontWeight.w600,
      ),
    ),
    
    // Divider
    dividerTheme: DividerThemeData(
      color: borderLight,
      thickness: 1,
      space: 1,
    ),
    
    // Dialog
    dialogTheme: DialogTheme(
      backgroundColor: cardLight,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusLg,
      ),
    ),
    
    // Bottom Sheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: cardLight,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    
    // Snackbar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: const Color(0xF0111827),
      contentTextStyle: const TextStyle(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusMd,
      ),
    ),
    
    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: textMainLight,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: textMainLight,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: textMainLight,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: textMainLight,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: textMainLight,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: textMainLight,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textMainLight,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textMainLight,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMutedLight,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: textMainLight,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: textMutedLight,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: textMutedLight,
      ),
    ),
  );

  // ============================================
  // Dark Theme
  // ============================================
  
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    
    // Color Scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      brightness: Brightness.dark,
      primary: primaryColor,
      error: danger,
      surface: cardDark,
    ),
    
    // Scaffold
    scaffoldBackgroundColor: backgroundDark,
    
    // AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        color: textMainDark,
        fontSize: 18,
        fontWeight: FontWeight.w800,
      ),
      iconTheme: IconThemeData(color: textMainDark),
      systemOverlayStyle: SystemUiOverlayStyle.light,
    ),
    
    // Card
    cardTheme: CardTheme(
      elevation: 0,
      color: cardDark,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusLg,
        side: BorderSide(color: borderDark),
      ),
    ),
    
    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1A1A1C),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: BorderSide(color: borderDark),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: BorderSide(color: borderDark),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: const BorderSide(color: primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: borderRadiusMd,
        borderSide: const BorderSide(color: danger),
      ),
      labelStyle: const TextStyle(
        color: textMutedDark,
        fontWeight: FontWeight.w600,
      ),
      hintStyle: TextStyle(
        color: textMutedDark.withOpacity(0.6),
        fontWeight: FontWeight.w500,
      ),
    ),
    
    // Elevated Button
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadiusMd,
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
    
    // Outlined Button
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: textMainDark,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadiusMd,
        ),
        side: BorderSide(color: borderDark),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 14,
        ),
      ),
    ),
    
    // Bottom Navigation
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: cardDark,
      selectedItemColor: primaryColor,
      unselectedItemColor: textMutedDark,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
    
    // Navigation Rail
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: cardDark,
      selectedIconTheme: const IconThemeData(color: primaryColor),
      unselectedIconTheme: IconThemeData(color: textMutedDark),
    ),
    
    // Divider
    dividerTheme: DividerThemeData(
      color: borderDark,
      thickness: 1,
      space: 1,
    ),
    
    // Dialog
    dialogTheme: DialogTheme(
      backgroundColor: cardDark,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusLg,
      ),
    ),
    
    // Bottom Sheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: cardDark,
      elevation: 8,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
    
    // Snackbar
    snackBarTheme: SnackBarThemeData(
      backgroundColor: const Color(0xF0111827),
      contentTextStyle: const TextStyle(color: Colors.white),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadiusMd,
      ),
    ),
    
    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: textMainDark,
      ),
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: textMainDark,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w800,
        color: textMainDark,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: textMainDark,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: textMainDark,
      ),
      titleSmall: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: textMainDark,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: textMainDark,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: textMainDark,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMutedDark,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: textMainDark,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: textMutedDark,
      ),
      labelSmall: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: textMutedDark,
      ),
    ),
  );

  // ============================================
  // Helper Methods
  // ============================================
  
  /// Get category color
  static Color getCategoryColor(String? category) {
    return categoryColors[category?.toUpperCase()] ?? categoryColors['OTHER']!;
  }
  
  /// Get status color
  static Color getStatusColor(String? status) {
    return statusColors[status?.toUpperCase()] ?? statusColors['PENDING']!;
  }
  
  /// Get alert color based on days until due
  static Color getAlertColor(int daysUntilDue, String status) {
    if (status == 'COMPLETED') return success;
    if (daysUntilDue < 0) return danger; // Overdue
    if (daysUntilDue == 0) return danger; // Due today
    if (daysUntilDue <= 3) return warning; // Due soon
    if (daysUntilDue <= 7) return warning; // This week
    return success; // OK
  }
}