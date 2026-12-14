import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/models/mofumofu_entry.dart';
import 'package:mofumofu_diary/services/mofumofu_controller.dart';
import 'package:mofumofu_diary/theme/app_theme.dart';

/// 日めくりカレンダー画面
///
/// 過去に生成したもふもふ動物を左右スワイプで振り返り、なでなでできます。
/// （Step 5 で日めくりスワイプUIと過去データの表示を実装予定です）
class CalendarScreen extends StatelessWidget {
  const CalendarScreen({
    super.key,
    required this.controller,
  });

  final MofumofuController controller;

  @override
  Widget build(BuildContext context) {
    final todayLabel = MofumofuEntry.formatJapaneseDate(controller.today);

    return Scaffold(
      appBar: AppBar(
        title: const Text('日めくりカレンダー'),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.beige,
                        borderRadius: BorderRadius.circular(16),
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
                    Container(
                      width: 96,
                      height: 96,
                      decoration: const BoxDecoration(
                        color: AppTheme.beige,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.calendar_today_outlined,
                        size: 42,
                        color: AppTheme.softBrown,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      '日めくりカレンダー（Step 5で実装予定）',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.deepBrown,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      '左右のスワイプで日付をめくり、\nこれまで出会ったもふもふたちを\nいつでもなでなでできるようになります。',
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
  }
}
