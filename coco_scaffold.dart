import 'package:flutter/material.dart';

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

class CocoHomeScaffold extends StatefulWidget {
  const CocoHomeScaffold({super.key});

  @override
  State<CocoHomeScaffold> createState() => _CocoHomeScaffoldState();
}

class _CocoHomeScaffoldState extends State<CocoHomeScaffold> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    _CocoSectionView(
      title: 'الرئيسية',
      subtitle: 'خلاصة COCO القصيرة بتصميم داكن زمردي',
      icon: Icons.home_rounded,
    ),
    _CocoSectionView(
      title: 'الأصدقاء',
      subtitle: 'متابعة الأصدقاء والتفاعلات',
      icon: Icons.people_alt_rounded,
    ),
    _CocoSectionView(
      title: 'استوديو النشر',
      subtitle: 'إضافة محتوى جديد بدون بث مباشر',
      icon: Icons.add_box_rounded,
    ),
    _CocoSectionView(
      title: 'النشاط',
      subtitle: 'الإشعارات والتنبيهات الأخيرة',
      icon: Icons.notifications_rounded,
    ),
    _CocoSectionView(
      title: 'الملف الشخصي',
      subtitle: 'بيانات الحساب والمنشورات المحفوظة',
      icon: Icons.person_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A261D),
              CocoMainApp.darkBg,
            ],
          ),
        ),
        child: SafeArea(
          child: _pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0B1914),
        selectedItemColor: CocoMainApp.emerald,
        unselectedItemColor: Colors.white60,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            activeIcon: Icon(Icons.people_alt_rounded),
            label: 'الأصدقاء',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            activeIcon: Icon(Icons.add_box_rounded),
            label: 'نشر',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_none),
            activeIcon: Icon(Icons.notifications_rounded),
            label: 'النشاط',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person_rounded),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }
}

class _CocoSectionView extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _CocoSectionView({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(maxWidth: 420),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0x2610B981),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: CocoMainApp.emerald.withValues(alpha: 0.45),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48, color: CocoMainApp.emerald),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
