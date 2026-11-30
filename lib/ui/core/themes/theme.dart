import 'package:material_ui/material_ui.dart';

// TODO: Themes
abstract final class AppTheme {
  static ThemeData get theme => ThemeData(
    filledButtonTheme: FilledButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[900],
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
  );
}
