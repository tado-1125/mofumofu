import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/data/dummy_posts.dart';
import 'package:mofumofu_diary/models/post.dart';
import 'package:mofumofu_diary/widgets/post_card.dart';

/// ホーム画面（フィード）
///
/// 投稿を縦スワイプで1件ずつ閲覧でき、上部のボタンで動物の種類を絞り込めます。
class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  /// 表示するすべてのダミー投稿リスト
  late final List<Post> _posts;

  /// 現在選択している動物の種類（null のときは「すべて」を表示）
  AnimalType? _selectedAnimal;

  /// PageView（縦スワイプ）のページ位置を管理するコントローラー
  final PageController _pageController = PageController();

  /// 現在表示しているページの番号（0始まり）
  int _currentPageIndex = 0;

  @override
  void initState() {
    super.initState();
    // 画面が作られるときにダミーデータを読み込む
    _posts = createDummyPosts();
  }

  @override
  void dispose() {
    // 画面が閉じられるときにコントローラーを解放する（メモリリーク防止）
    _pageController.dispose();
    super.dispose();
  }

  /// 選択中のフィルターに合わせて絞り込んだ投稿リストを返す
  List<Post> get _filteredPosts {
    if (_selectedAnimal == null) {
      return _posts;
    }
    return _posts
        .where((post) => post.animalType == _selectedAnimal)
        .toList();
  }

  /// 上部のフィルターボタンが押されたときの処理
  void _onSelectAnimal(AnimalType? animal) {
    setState(() {
      _selectedAnimal = animal;
      _currentPageIndex = 0;
    });

    // フィルターを切り替えたら最初の投稿（0ページ目）に戻す
    if (_pageController.hasClients) {
      _pageController.jumpToPage(0);
    }
  }

  /// 「なでなで」ボタン（肉球マーク）が押されたときの処理
  void _togglePet(Post post) {
    setState(() {
      post.isPetted = !post.isPetted;
      if (post.isPetted) {
        post.petCount += 1;
      } else {
        post.petCount -= 1;
      }
    });
  }

  /// 「保存」ボタンが押されたときの処理
  void _toggleSave(Post post) {
    setState(() {
      post.isSaved = !post.isSaved;
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPosts = _filteredPosts;

    return Stack(
      children: [
        // 背面：縦スワイプで1件ずつ表示する投稿フィード
        if (filteredPosts.isEmpty)
          const Center(
            child: Text(
              'この種類の投稿はまだありません',
              style: TextStyle(fontSize: 16, color: Color(0xFF5D4037)),
            ),
          )
        else
          PageView.builder(
            controller: _pageController,
            // 縦方向にスワイプできるようにする
            scrollDirection: Axis.vertical,
            itemCount: filteredPosts.length,
            onPageChanged: (index) {
              setState(() {
                _currentPageIndex = index;
              });
            },
            itemBuilder: (context, index) {
              final post = filteredPosts[index];
              return PostCard(
                post: post,
                onPetTap: () => _togglePet(post),
                onSaveTap: () => _toggleSave(post),
              );
            },
          ),

        // 前面（上部）：アプリ名と動物の種類フィルターバー
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ヘッダー行（アプリ名と現在のページ番号）
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.85),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.pets,
                            size: 18,
                            color: Color(0xFF8D6E63),
                          ),
                          SizedBox(width: 6),
                          Text(
                            'もふもふ日記',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4E342E),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (filteredPosts.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.8),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          '${_currentPageIndex + 1} / ${filteredPosts.length}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF5D4037),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),

                // 動物の種類で絞り込むボタン一覧（横にスクロール可能）
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _FilterChipButton(
                        label: 'すべて',
                        isSelected: _selectedAnimal == null,
                        onTap: () => _onSelectAnimal(null),
                      ),
                      const SizedBox(width: 8),
                      // AnimalType の全項目（猫・犬・うさぎ・その他）をボタンにする
                      for (final animal in AnimalType.values) ...[
                        _FilterChipButton(
                          label: animal.label,
                          isSelected: _selectedAnimal == animal,
                          onTap: () => _onSelectAnimal(animal),
                        ),
                        const SizedBox(width: 8),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// フィルター用の丸みのあるボタンウィジェット
class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => onTap(),
      showCheckmark: false,
      selectedColor: const Color(0xFF8D6E63),
      backgroundColor: Colors.white.withValues(alpha: 0.85),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : const Color(0xFF4E342E),
        fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
      ),
      side: BorderSide(
        color: isSelected
            ? const Color(0xFF8D6E63)
            : const Color(0xFFD7CCC8),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}
