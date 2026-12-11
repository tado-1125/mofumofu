import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/screens/main_navigation_screen.dart';

void main() {
  runApp(const MofumofuDiaryApp());
}

/// 「もふもふ日記」アプリ全体のルートウィジェット
class MofumofuDiaryApp extends StatelessWidget {
  const MofumofuDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'もふもふ日記',
      // 右上の「DEBUG」帯を消して見やすくする
      debugShowCheckedModeBanner: false,
      // Linuxデスクトップでもマウスドラッグで縦スワイプできるようにする設定
      scrollBehavior: const _DesktopFriendlyScrollBehavior(),
      theme: ThemeData(
        // 癒やし系の温かみのある配色テーマ
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB59D),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

/// デスクトップ環境（Linuxなど）でもマウスドラッグでスワイプできるようにする設定
class _DesktopFriendlyScrollBehavior extends MaterialScrollBehavior {
  const _DesktopFriendlyScrollBehavior();

  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}
