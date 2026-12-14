import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/screens/calendar_screen.dart';
import 'package:mofumofu_diary/screens/generate_screen.dart';
import 'package:mofumofu_diary/screens/home_screen.dart';
import 'package:mofumofu_diary/services/mofumofu_controller.dart';
import 'package:mofumofu_diary/services/mofumofu_generator_service.dart';
import 'package:mofumofu_diary/services/mofumofu_storage_service.dart';
import 'package:mofumofu_diary/theme/app_theme.dart';

/// 画面下のナビゲーションバー（3つのタブ）を管理するメイン画面
///
/// 「ホーム」「生成」「カレンダー」の3画面を切り替え、
/// 共通の MofumofuController を各画面へ渡します。
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({
    super.key,
    this.controller,
  });

  /// テスト時などに外部からコントローラーを差し込めるようにしておく（省略時は自動生成）
  final MofumofuController? controller;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  /// 現在選択しているタブの番号（0: ホーム, 1: 生成, 2: カレンダー）
  int _selectedIndex = 0;

  /// アプリ全体のもふもふデータを管理するコントローラー
  late final MofumofuController _controller;

  /// この画面内でコントローラーを作成したかどうか（dispose 判定用）
  late final bool _ownsController;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
      _ownsController = false;
    } else {
      _controller = MofumofuController(
        storageService: InMemoryMofumofuStorageService(),
        generatorService: StubMofumofuGeneratorService(),
      );
      _ownsController = true;
    }
    _controller.loadEntries();
  }

  @override
  void dispose() {
    if (_ownsController) {
      _controller.dispose();
    }
    super.dispose();
  }

  /// タブを切り替える共通メソッド
  void _selectTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack を使うことで、タブを切り替えても各画面の状態が維持されます
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            controller: _controller,
            onTapGoToGenerate: () => _selectTab(1),
          ),
          GenerateScreen(
            controller: _controller,
          ),
          CalendarScreen(
            controller: _controller,
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined, color: AppTheme.mutedBrown),
            selectedIcon: Icon(Icons.home, color: AppTheme.deepBrown),
            label: 'ホーム',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined, color: AppTheme.mutedBrown),
            selectedIcon: Icon(Icons.auto_awesome, color: AppTheme.deepBrown),
            label: '生成',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.calendar_today_outlined,
              color: AppTheme.mutedBrown,
            ),
            selectedIcon: Icon(
              Icons.calendar_today,
              color: AppTheme.deepBrown,
            ),
            label: 'カレンダー',
          ),
        ],
      ),
    );
  }
}
