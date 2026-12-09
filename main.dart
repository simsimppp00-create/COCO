import 'package:flutter/material.dart';
import 'coco_scaffold.dart';

void main() {
  runApp(const CocoApp());
}

class CocoApp extends StatelessWidget {
  const CocoApp({super.key});

  static const Color emerald = Color(0xFF10B981);
  static const Color darkBg = Color(0xFF07110E);
  static const Color glassCard = Color(0x2610B981);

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
      home: const CocoAuthScreen(),
    );
  }
}

class CocoAuthScreen extends StatefulWidget {
  const CocoAuthScreen({super.key});

  @override
  State<CocoAuthScreen> createState() => _CocoAuthScreenState();
}

class _CocoAuthScreenState extends State<CocoAuthScreen> {
  bool isRegisterMode = true;
  bool useUsernameLogin = true;
  String statusMessage = '';

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController otpController = TextEditingController();

  final RegExp usernameRegex = RegExp(r'^[a-z0-9_]{3,20}$');

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    otpController.dispose();
    super.dispose();
  }

  void _openMainScaffold() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => const CocoHomeScaffold(),
      ),
    );
  }

  void _submit() {
    if (isRegisterMode) {
      final username = usernameController.text.trim();
      final email = emailController.text.trim();
      final otp = otpController.text.trim();

      if (!usernameRegex.hasMatch(username)) {
        setState(() {
          statusMessage =
              'اسم المستخدم يجب أن يكون من 3 إلى 20 حرفاً (a-z, 0-9, _)';
        });
        return;
      }
      if (!email.contains('@')) {
        setState(() {
          statusMessage = 'أدخل بريداً إلكترونياً صحيحاً لإرسال الرمز';
        });
        return;
      }
      if (otp.length < 4) {
        setState(() {
          statusMessage = 'أدخل رمز التحقق (OTP)';
        });
        return;
      }
      _openMainScaffold();
    } else {
      final identifier = useUsernameLogin
          ? usernameController.text.trim()
          : emailController.text.trim();
      final otp = otpController.text.trim();

      if (useUsernameLogin && !usernameRegex.hasMatch(identifier)) {
        setState(() {
          statusMessage =
              'أدخل اسم مستخدم صحيحاً (3 إلى 20 حرفاً: a-z, 0-9, _)';
        });
        return;
      }
      if (!useUsernameLogin && !identifier.contains('@')) {
        setState(() {
          statusMessage = 'أدخل بريداً إلكترونياً صحيحاً';
        });
        return;
      }
      if (otp.length < 4) {
        setState(() {
          statusMessage = 'أدخل رمز التحقق للمتابعة';
        });
        return;
      }
      _openMainScaffold();
    }
  }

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
              CocoApp.darkBg,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 420),
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: CocoApp.glassCard,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: CocoApp.emerald.withValues(alpha: 0.45),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'COCO',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                        color: CocoApp.emerald,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isRegisterMode ? 'إنشاء حساب' : 'تسجيل الدخول',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (isRegisterMode) ...[
                      TextField(
                        controller: usernameController,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'اسم المستخدم (3-20: a-z, 0-9, _)',
                          prefixText: '@',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'البريد الإلكتروني',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'رمز التحقق (OTP)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ] else ...[
                      Row(
                        children: [
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('اليوزر + الرمز'),
                              selected: useUsernameLogin,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() {
                                    useUsernameLogin = true;
                                    statusMessage = '';
                                  });
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: ChoiceChip(
                              label: const Text('البريد + الرمز'),
                              selected: !useUsernameLogin,
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() {
                                    useUsernameLogin = false;
                                    statusMessage = '';
                                  });
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      if (useUsernameLogin)
                        TextField(
                          controller: usernameController,
                          textDirection: TextDirection.ltr,
                          decoration: const InputDecoration(
                            labelText: 'اسم المستخدم',
                            prefixText: '@',
                            border: OutlineInputBorder(),
                          ),
                        )
                      else
                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          textDirection: TextDirection.ltr,
                          decoration: const InputDecoration(
                            labelText: 'البريد الإلكتروني',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: otpController,
                        keyboardType: TextInputType.number,
                        textDirection: TextDirection.ltr,
                        decoration: const InputDecoration(
                          labelText: 'رمز التحقق (OTP)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      if (!useUsernameLogin) ...[
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              setState(() {
                                statusMessage =
                                    'تم تجهيز خيار إعادة إرسال الرمز للبريد الإلكتروني';
                              });
                            },
                            child: const Text(
                              'نسيت رمز',
                              style: TextStyle(color: CocoApp.emerald),
                            ),
                          ),
                        ),
                      ],
                    ],
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CocoApp.emerald,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        isRegisterMode ? 'متابعة إنشاء الحساب' : 'دخول',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          isRegisterMode = !isRegisterMode;
                          statusMessage = '';
                        });
                      },
                      child: Text(
                        isRegisterMode
                            ? 'هل لديك حساب؟'
                            : 'إنشاء حساب جديد',
                        style: const TextStyle(color: CocoApp.emerald),
                      ),
                    ),
                    if (statusMessage.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        statusMessage,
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
            ),
          ),
        ),
      ),
    );
  }
}
