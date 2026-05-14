import 'package:flutter/material.dart';
import 'screens/accessible_form.dart';

void main() {
  runApp(const MyAccessibleApp());
}

class MyAccessibleApp extends StatefulWidget {
  const MyAccessibleApp({super.key});

  @override
  State<MyAccessibleApp> createState() => _MyAccessibleAppState();
}

class _MyAccessibleAppState extends State<MyAccessibleApp> {
  bool isDarkMode = false;
  double globalFontSize = 16;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  void changeFontSize(double size) {
    setState(() {
      globalFontSize = size;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Accesible Flutter',
      debugShowCheckedModeBanner: false,

      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      theme: ThemeData(
        brightness: Brightness.light,
        colorSchemeSeed: Colors.blue,

        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: globalFontSize, height: 1.5),
          bodyMedium: TextStyle(fontSize: globalFontSize - 2, height: 1.5),
        ),

        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFFF6B00), width: 3),
          ),
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.blue,

        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: globalFontSize, height: 1.5),
          bodyMedium: TextStyle(fontSize: globalFontSize - 2, height: 1.5),
        ),

        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFFF6B00), width: 3),
          ),
        ),
      ),

      home: AccessibleFormScreen(
        isDarkMode: isDarkMode,
        onToggleTheme: toggleTheme,
        globalFontSize: globalFontSize,
        onFontSizeChanged: changeFontSize,
      ),
    );
  }
}
