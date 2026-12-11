import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/screens/home_feed_screen.dart';
import 'package:mofumofu_diary/screens/placeholder_screen.dart';

/// 画面下のナビゲーションバー（3つのタブ）を管理するメイン画面
///
/// 「ホーム」「マップ」「投稿」の3画面を切り替えて表示します。
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  /// 現在選択しているタブの番号（0: ホーム, 1: マップ, 2: 投稿）
  int _selectedIndex = 0;

  /// 各タブに対応する画面のリスト
  static const List<Widget> _screens = [
    HomeFeedScreen(),
    PlaceholderScreen(
      title: 'マップ',
      icon: Icons.map_outlined,
      description: 'もふもふスポットを探せるマップ機能は\n次のステップで作る予定です。',
    ),
    PlaceholderScreen(
      title: '投稿',
      icon: Icons.add_a_photo_outlined,
      description: 'もふもふ写真を投稿する機能は\n次のステップで作る予定です。',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack を使うと、タブを切り替えてもホーム画面の位置や
      // 「いいね」「保存」の状態がそのまま保たれます。
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: const Color(0xFFFFFAF5),
        indicatorColor: const Color(0xFFFFE0CC),
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Color(0xFF6D4C41)),
            label: 'ホーム',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(Icons.map, color: Color(0xFF6D4C41)),
            label: 'マップ',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_box_outlined),
            selectedIcon: Icon(Icons.add_box, color: Color(0xFF6D4C41)),
            label: '投稿',
          ),
        ],
      ),
    );
  }
}
