import 'package:flutter/material.dart';
import 'coco_scaffold.dart';

void main() {
  runApp(const CocoMainApp());
}

class CocoMainApp extends StatelessWidget {
  const CocoMainApp({super.key});

  static const Color emerald = Color(0xFF10B981);
  static const Color darkBg = Color(0xFF07110E);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'COCO',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: darkBg,
        colorScheme: const ColorScheme.dark(
          primary: emerald,
          secondary: emerald,
          surface: darkBg,
        ),
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const CocoHomeScaffold(),
    );
  }
}
