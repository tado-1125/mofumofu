import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/services/mofumofu_controller.dart';
import 'package:mofumofu_diary/theme/app_theme.dart';

/// 生成画面
///
/// 一日一匹のもふもふ動物を生成し、ローディング表示・結果表示・生成制限を管理します。
/// （Step 6 で仮の生成処理・ローディング演出を実装予定です）
class GenerateScreen extends StatelessWidget {
  const GenerateScreen({
    super.key,
    required this.controller,
  });

  final MofumofuController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final hasGenerated = controller.hasGeneratedToday;

        return Scaffold(
          appBar: AppBar(
            title: const Text('もふもふ生成'),
          ),
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 32,
                    ),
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
                            Icons.auto_awesome,
                            size: 46,
                            color: AppTheme.softBrown,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          hasGenerated
                              ? '今日のもふもふはすでに生成済みです'
                              : 'もふもふ生成画面（Step 6で実装予定）',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.deepBrown,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          '新しいもふもふとの出会いは一日一匹まで。\n通常時となでなで時の2種類の画像を生成します。',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 13.5,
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
          ),
        );
      },
    );
  }
}
