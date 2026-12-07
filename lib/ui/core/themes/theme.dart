import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static ThemeData get theme => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue[500]!,
      primary: Colors.blue[500],
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(15)),
        ),
        padding: EdgeInsets.all(15),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.black,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.all(Radius.circular(15)),
        ),
        padding: EdgeInsets.all(15),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        textStyle: TextStyle(fontWeight: FontWeight.w600),
        foregroundColor: Colors.blue[500],
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
      ),
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.grey[900],
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),

    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: Colors.grey[800],
        borderRadius: BorderRadius.circular(10),
      ),
      textStyle: TextStyle(color: Colors.white),
    ),

    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: Colors.grey[900],
      contentTextStyle: TextStyle(color: Colors.white),
      actionTextColor: Colors.blue[500],
      dismissDirection: DismissDirection.horizontal,
    ),

    textSelectionTheme: TextSelectionThemeData(
      cursorColor: Colors.grey[900],
      selectionColor: Colors.grey[400]!.withValues(alpha: 0.4),
      selectionHandleColor: Colors.grey[900],
    ),

    inputDecorationTheme: InputDecorationTheme(
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue[500]!, width: 2),
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
