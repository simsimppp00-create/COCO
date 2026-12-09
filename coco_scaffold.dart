import 'package:flutter/material.dart';
import 'main.dart';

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
    _CocoHomeFeedTab(),
    _CocoFriendsTab(),
    _CocoCreatePostTab(),
    _CocoActivityTab(),
    _CocoProfileTab(),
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

class _CocoFriendsTab extends StatefulWidget {
  const _CocoFriendsTab();

  @override
  State<_CocoFriendsTab> createState() => _CocoFriendsTabState();
}

class _CocoFriendsTabState extends State<_CocoFriendsTab> {
  final List<bool> following = [true, false, true];

  final List> friends = const [
    {'handle': '@noor_clips', 'name': 'نور', 'note': 'نشر مقطع قصير قبل قليل'},
    {'handle': '@sam_edit', 'name': 'سام', 'note': 'تفاعل مع منشورك الأخير'},
    {'handle': '@lina_v', 'name': 'لينا', 'note': 'مبدعة محتوى قصير في COCO'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'الأصدقاء',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CocoMainApp.emerald,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'قائمة الأصدقاء وحالة المتابعة المحلية',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 14),
        for (int i = 0; i < friends.length; i++)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0x2610B981),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: CocoMainApp.emerald.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFF0A261D),
                  child: Icon(Icons.person_rounded, color: CocoMainApp.emerald),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${friends[i]['name']} (${friends[i]['handle']})',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        friends[i]['note']!,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      following[i] = !following[i];
                    });
                  },
                  child: Text(
                    following[i] ? 'متابَع' : 'متابعة',
                    style: TextStyle(
                      color: following[i]
                          ? CocoMainApp.emerald
                          : Colors.white70,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CocoActivityTab extends StatelessWidget {
  const _CocoActivityTab();

  final List> items = const [
    {'title': 'أعجب @sam_edit بمنشورك القصير', 'time': 'منذ 5 دقائق'},
    {'title': 'بدأ @lina_v بمتابعتك', 'time': 'منذ 20 دقيقة'},
    {'title': 'تم حفظ مسودة المنشور بنجاح', 'time': 'اليوم'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'النشاط',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CocoMainApp.emerald,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'آخر التفاعلات والتنبيهات في COCO',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 14),
        for (final item in items)
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0x2610B981),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: CocoMainApp.emerald.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.notifications_active_rounded,
                  color: CocoMainApp.emerald,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title']!,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item['time']!,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _CocoProfileTab extends StatelessWidget {
  const _CocoProfileTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'حسابي',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CocoMainApp.emerald,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0x2610B981),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: CocoMainApp.emerald.withValues(alpha: 0.45),
            ),
          ),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 34,
                backgroundColor: Color(0xFF0A261D),
                child: Icon(
                  Icons.person_rounded,
                  size: 38,
                  color: CocoMainApp.emerald,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                '@coco_user',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: CocoMainApp.emerald,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'حساب محلي جاهز في COCO',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 16),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ProfileStatItem(label: 'المنشورات', value: '3'),
                  _ProfileStatItem(label: 'المتابِعون', value: '120'),
                  _ProfileStatItem(label: 'المتابَعون', value: '45'),
                ],
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => const CocoAuthScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.logout_rounded, color: CocoMainApp.emerald),
                label: const Text(
                  'تسجيل الخروج',
                  style: TextStyle(color: CocoMainApp.emerald),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0x2610B981),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: CocoMainApp.emerald.withValues(alpha: 0.35),
            ),
          ),
          child: const Row(
            children: [
              Icon(Icons.bookmark_rounded, color: CocoMainApp.emerald),
              SizedBox(width: 10),
              Text(
                'المنشورات المحفوظة (معاينة محلية)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProfileStatItem extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileStatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: CocoMainApp.emerald,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}

class _CocoCreatePostTab extends StatefulWidget {
  const _CocoCreatePostTab();

  @override
  State<_CocoCreatePostTab> createState() => _CocoCreatePostTabState();
}

class _CocoCreatePostTabState extends State<_CocoCreatePostTab> {
  bool isVideoMode = true;
  String postStatus = '';
  final TextEditingController captionController = TextEditingController();
  final TextEditingController tagsController = TextEditingController();

  @override
  void dispose() {
    captionController.dispose();
    tagsController.dispose();
    super.dispose();
  }

  void _publishDraft() {
    final caption = captionController.text.trim();
    if (caption.isEmpty) {
      setState(() {
        postStatus = 'اكتب وصفاً مختصراً للمنشور قبل النشر';
      });
      return;
    }
    final mediaType = isVideoMode ? 'فيديو قصير' : 'صورة';
    setState(() {
      postStatus = 'تم تجهيز مسودة ($mediaType): "$caption"';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'استوديو النشر',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: CocoMainApp.emerald,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'إنشاء منشور جديد في COCO بدون بث مباشر',
          style: TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0x2610B981),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: CocoMainApp.emerald.withValues(alpha: 0.45),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('فيديو قصير'),
                      selected: isVideoMode,
                      onSelected: (v) {
                        if (v) setState(() => isVideoMode = true);
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('صورة'),
                      selected: !isVideoMode,
                      onSelected: (v) {
                        if (v) setState(() => isVideoMode = false);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                height: 140,
                decoration: BoxDecoration(
                  color: const Color(0xFF0A1F18),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: CocoMainApp.emerald.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isVideoMode
                          ? Icons.videocam_rounded
                          : Icons.image_rounded,
                      size: 42,
                      color: CocoMainApp.emerald,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isVideoMode
                          ? 'اختيار مقطع فيديو قصير (معاينة محلية)'
                          : 'اختيار صورة للنشر (معاينة محلية)',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: captionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'وصف المنشور',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: tagsController,
                decoration: const InputDecoration(
                  labelText: 'الوسوم (مثال: #COCO #قصير)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _publishDraft,
                style: ElevatedButton.styleFrom(
                  backgroundColor: CocoMainApp.emerald,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'نشر الآن',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              if (postStatus.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  postStatus,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF6EE7B7),
                    fontSize: 13,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _CocoHomeFeedTab extends StatefulWidget {
  const _CocoHomeFeedTab();

  @override
  State<_CocoHomeFeedTab> createState() => _CocoHomeFeedTabState();
}

class _CocoHomeFeedTabState extends State<_CocoHomeFeedTab> {
  int selectedFilter = 0;
  final List<bool> likedPosts = [false, false, false];
  String feedNotice = '';

  final List> posts = const [
    {
      'user': '@coco_creator',
      'title': 'لقطة قصيرة أولى في COCO',
      'tag': '#COCO #قصير',
    },
    {
      'user': '@emerald_studio',
      'title': 'تجربة مونتاج سريع بواجهة داكنة',
      'tag': '#إبداع #محتوى',
    },
    {
      'user': '@daily_clips',
      'title': 'مقتطف يومي بدون بث مباشر',
      'tag': '#يومي #فيديو',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'COCO',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: CocoMainApp.emerald,
              ),
            ),
            Row(
              children: [
                ChoiceChip(
                  label: const Text('لك'),
                  selected: selectedFilter == 0,
                  onSelected: (v) {
                    if (v) setState(() => selectedFilter = 0);
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('متابَعون'),
                  selected: selectedFilter == 1,
                  onSelected: (v) {
                    if (v) setState(() => selectedFilter = 1);
                  },
                ),
              ],
            ),
          ],
        ),
        if (feedNotice.isNotEmpty) ...[
          const SizedBox(height: 10),
          Text(
            feedNotice,
            style: const TextStyle(color: Color(0xFF6EE7B7), fontSize: 13),
          ),
        ],
        const SizedBox(height: 14),
        for (int i = 0; i < posts.length; i++) ...[
          Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0x2610B981),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: CocoMainApp.emerald.withValues(alpha: 0.45),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  posts[i]['user']!,
                  style: const TextStyle(
                    color: CocoMainApp.emerald,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A1F18),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.play_circle_fill_rounded,
                      size: 54,
                      color: CocoMainApp.emerald,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  posts[i]['title']!,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  posts[i]['tag']!,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          likedPosts[i] = !likedPosts[i];
                        });
                      },
                      icon: Icon(
                        likedPosts[i]
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        color: likedPosts[i]
                            ? CocoMainApp.emerald
                            : Colors.white70,
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          feedNotice =
                              'تمت مشاركة منشور ${posts[i]['user']}';
                        });
                      },
                      icon: const Icon(
                        Icons.share_outlined,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
