import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

const String appUrl = String.fromEnvironment('APP_URL');

void main() => runApp(const StudentAffairsApp());

class StudentAffairsApp extends StatelessWidget {
  const StudentAffairsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'شؤون الطلاب - جول مسحة',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD4AF37), brightness: Brightness.dark),
        scaffoldBackgroundColor: const Color(0xFF0B0D12),
      ),
      home: const AppHome(),
    );
  }
}

class AppHome extends StatefulWidget {
  const AppHome({super.key});
  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  WebViewController? controller;
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    if (appUrl.trim().isNotEmpty) {
      final uri = Uri.tryParse(appUrl);
      if (uri == null || !uri.hasScheme || (uri.scheme != 'https' && uri.scheme != 'http')) {
        error = 'رابط التطبيق غير صحيح. أعد البناء مع APP_URL يحتوي على رابط http أو https.';
        loading = false;
      } else {
        controller = WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(NavigationDelegate(
            onPageFinished: (_) { if (mounted) setState(() => loading = false); },
            onWebResourceError: (e) { if (e.isForMainFrame == true && mounted) setState(() { error = 'تعذر فتح التطبيق. تحقق من اتصال الإنترنت ورابط الخادم.'; loading = false; }); },
          ))
          ..loadRequest(uri);
      }
    } else {
      loading = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (controller == null) {
      return Scaffold(body: Center(child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.school_rounded, size: 64, color: Color(0xFFD4AF37)),
          const SizedBox(height: 18),
          const Text('شؤون الطلاب - جول مسحة', style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          const SizedBox(height: 12),
          Text(error ?? 'تم إعداد مشروع Android. لعرض النظام وتشغيل تسجيل الدخول والحضور، يجب نشر خادم الويب وقاعدة بيانات MySQL أولاً، ثم إعادة البناء مع APP_URL يساوي رابط النظام المنشور.', textAlign: TextAlign.center, style: const TextStyle(height: 1.7, color: Colors.white70)),
        ]),
      )));
    }
    return Scaffold(body: SafeArea(child: Stack(children: [
      WebViewWidget(controller: controller!),
      if (loading) const Center(child: CircularProgressIndicator(color: Color(0xFFD4AF37))),
      if (error != null) Center(child: Container(color: const Color(0xFF0B0D12), padding: const EdgeInsets.all(24), child: Text(error!, textAlign: TextAlign.center))),
    ])));
  }
}
