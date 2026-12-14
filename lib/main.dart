import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/screens/splash_screen.dart';
import 'package:mofumofu_diary/theme/app_theme.dart';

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
      // Linuxデスクトップでもマウスドラッグでスワイプできるようにする設定
      scrollBehavior: const _DesktopFriendlyScrollBehavior(),
      // アイボリー・ベージュ・淡いブラウンを基調とした温かみのあるテーマ
      theme: AppTheme.lightTheme,
      // 起動時はまずタイトル画面（SplashScreen）を表示する
      home: const SplashScreen(),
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
