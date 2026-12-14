import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/screens/main_navigation_screen.dart';

/// アプリ起動時に最初に表示するタイトル画面（スプラッシュ画面）
///
/// 「もふもふ日記」のタイトルをふわっと表示したあと、
/// 約1.8秒後に自動でメイン画面（ホーム）へ切り替わります。
/// 画面をタップすると待たずにすぐ進むこともできます。
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  /// 自動で次の画面へ進むためのタイマー
  Timer? _timer;

  /// 二重に画面遷移しないためのフラグ
  bool _hasNavigated = false;

  /// ふわっと表示するアニメーション用（初期値は透明→すぐ1.0にする）
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();

    // 最初のフレーム描画直後にふわっと表示させる
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _opacity = 1.0;
      });
    });

    // 約1.8秒後に自動でメイン画面へ遷移する
    _timer = Timer(const Duration(milliseconds: 1800), _goToMainScreen);
  }

  @override
  void dispose() {
    // 画面を閉じるときにタイマーを必ずキャンセルする
    _timer?.cancel();
    super.dispose();
  }

  /// メイン画面へフェードしながら切り替える処理
  void _goToMainScreen() {
    if (_hasNavigated || !mounted) return;
    _hasNavigated = true;
    _timer?.cancel();

    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 450),
        pageBuilder: (_, _, _) => const MainNavigationScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(
            opacity: animation,
            child: child,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _goToMainScreen,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFFF8F2),
                Color(0xFFFFE4D6),
              ],
            ),
          ),
          child: Center(
            child: AnimatedOpacity(
              opacity: _opacity,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOut,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 肉球ロゴアイコン
                  Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8D6E63).withValues(alpha: 0.14),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.pets,
                      size: 56,
                      color: Color(0xFF8D6E63),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // アプリ名（タイトル）
                  const Text(
                    'もふもふ日記',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                      color: Color(0xFF4A372F),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // コンセプト文
                  const Text(
                    '一日一匹、ちいさな幸せ。',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF7D685E),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
