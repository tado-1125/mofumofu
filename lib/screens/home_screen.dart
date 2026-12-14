import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/models/mofumofu_entry.dart';
import 'package:mofumofu_diary/services/mofumofu_controller.dart';
import 'package:mofumofu_diary/theme/app_theme.dart';

/// ホーム画面
///
/// アプリ名・本日の日付・本日のもふもふ動物を表示します。
/// 本日まだ生成していない場合は、生成画面へ進むボタンを表示します。
/// （Step 3 でテスト用画像の表示、Step 4 でなでなで機能を追加していきます）
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.controller,
    required this.onTapGoToGenerate,
  });

  final MofumofuController controller;

  /// 「今日のもふもふを生成する」ボタンが押されたときに生成タブへ移動する処理
  final VoidCallback onTapGoToGenerate;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final todayLabel = MofumofuEntry.formatJapaneseDate(controller.today);
        final todayEntry = controller.todayEntry;

        return Scaffold(
          appBar: AppBar(
            title: const Text('もふもふ日記'),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: Column(
                children: [
                  // 本日の日付バッジ
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.beige,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      todayLabel,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.deepBrown,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 中央のメインエリア
                  Expanded(
                    child: Center(
                      child: todayEntry == null
                          ? _EmptyTodayCard(
                              onTapGoToGenerate: onTapGoToGenerate,
                            )
                          : Card(
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      todayEntry.name,
                                      style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: AppTheme.deepBrown,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      todayEntry.description,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        height: 1.6,
                                        color: AppTheme.mutedBrown,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// 本日まだもふもふを生成していないときに表示する案内カード
class _EmptyTodayCard extends StatelessWidget {
  const _EmptyTodayCard({required this.onTapGoToGenerate});

  final VoidCallback onTapGoToGenerate;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: const BoxDecoration(
                color: AppTheme.beige,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.pets,
                size: 48,
                color: AppTheme.softBrown,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              '今日のもふもふに会いに行こう',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.deepBrown,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              '一日一匹、あなただけの特別な\nもふもふ動物が生まれます。',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                height: 1.6,
                color: AppTheme.mutedBrown,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onTapGoToGenerate,
              icon: const Icon(Icons.auto_awesome),
              label: const Text('今日のもふもふを生成する'),
            ),
          ],
        ),
      ),
    );
  }
}
