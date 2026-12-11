import 'package:material_ui/material_ui.dart';

/// まだ作っていない機能（「マップ」「投稿」）用の仮画面
///
/// 画面中央にアイコンと「準備中」のメッセージを表示します。
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({
    super.key,
    required this.title,
    required this.icon,
    required this.description,
  });

  /// 画面のタイトル（例：「マップ」「投稿」）
  final String title;

  /// 中央に表示するアイコン
  final IconData icon;

  /// 補足メッセージ
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F2),
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFF8F2),
        foregroundColor: const Color(0xFF4E342E),
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFE4D6),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 48,
                  color: const Color(0xFF8D6E63),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                '準備中',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4E342E),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Color(0xFF795548),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
