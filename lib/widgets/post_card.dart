import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/models/post.dart';

/// 1件の投稿を画面いっぱいに表示するウィジェット
///
/// TikTokのような縦スワイプの1ページ分を担当します。
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.onPetTap,
    required this.onSaveTap,
  });

  /// 表示する投稿データ
  final Post post;

  /// 「なでなで」ボタン（肉球マーク）が押されたときに呼ばれる処理
  final VoidCallback onPetTap;

  /// 「保存」ボタンが押されたときに呼ばれる処理
  final VoidCallback onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      // ダミー写真の代わりになる、やさしい色合いのグラデーション背景
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [post.backgroundColor, post.accentColor],
        ),
      ),
      child: Stack(
        children: [
          // 中央のダミー写真エリア
          // なでなでボタンを押すと「通常の写真」と「なでなでされた写真」がふわっと切り替わる
          Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween<double>(begin: 0.92, end: 1.0).animate(
                      CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeOutBack,
                      ),
                    ),
                    child: child,
                  ),
                );
              },
              child: post.isPetted
                  ? _PettedPhotoPlaceholder(
                      key: ValueKey('petted_${post.id}'),
                      post: post,
                    )
                  : _NormalPhotoPlaceholder(
                      key: ValueKey('normal_${post.id}'),
                      post: post,
                    ),
            ),
          ),

          // 画面下部の投稿情報（左側）とアクションボタン（右側）
          Positioned(
            left: 16,
            right: 16,
            bottom: 24,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 左側：動物の種類・投稿者名・キャプション
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // 動物の種類ラベル
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: post.accentColor.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '# ${post.animalType.label}',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF4E342E),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // 投稿者名
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: post.backgroundColor,
                              child: const Icon(
                                Icons.person,
                                size: 16,
                                color: Color(0xFF5D4037),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                post.authorName,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3E2723),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // キャプション
                        Text(
                          post.caption,
                          style: const TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: Color(0xFF4E342E),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // 右側：「なでなで」ボタン（肉球マーク）と「保存」ボタン
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ActionButton(
                      icon: Icons.pets,
                      iconColor: post.isPetted
                          ? const Color(0xFFD81B60)
                          : const Color(0xFF5D4037),
                      buttonColor: post.isPetted
                          ? const Color(0xFFFFE0E6)
                          : Colors.white.withValues(alpha: 0.9),
                      label: '${post.petCount}',
                      tooltip: 'なでなで',
                      onTap: onPetTap,
                    ),
                    const SizedBox(height: 12),
                    _ActionButton(
                      icon: post.isSaved
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      iconColor: post.isSaved
                          ? const Color(0xFFFF8F00)
                          : const Color(0xFF5D4037),
                      buttonColor: Colors.white.withValues(alpha: 0.9),
                      label: post.isSaved ? '保存済み' : '保存',
                      tooltip: '保存',
                      onTap: onSaveTap,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// 通常時のダミー写真エリア
class _NormalPhotoPlaceholder extends StatelessWidget {
  const _NormalPhotoPlaceholder({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.65),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Icon(
            post.icon,
            size: 96,
            color: const Color(0xFF6D4C41),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '${post.animalType.label}のもふもふ写真（ダミー）',
            style: const TextStyle(
              color: Color(0xFF5D4037),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

/// なでなでボタンを押したあとに表示される「なでなでされた写真（ダミー）」エリア
///
/// 将来、本物の写真を使うときは、ここに「なでなでされたときの2枚目の写真」を表示できます。
class _PettedPhotoPlaceholder extends StatelessWidget {
  const _PettedPhotoPlaceholder({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 吹き出し風のリアクションメッセージ
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFD81B60).withValues(alpha: 0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Text(
            post.pettedReaction,
            style: const TextStyle(
              color: Color(0xFFAD1457),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 14),

        // ぽかぽか光る「なでなでされた画像」のダミー表現
        SizedBox(
          width: 210,
          height: 200,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 186,
                height: 186,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF0F3),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xFFF48FB1),
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF06292).withValues(alpha: 0.25),
                      blurRadius: 24,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      post.icon,
                      size: 72,
                      color: const Color(0xFFD81B60),
                    ),
                    const SizedBox(height: 4),
                    const Icon(
                      Icons.sentiment_very_satisfied,
                      size: 36,
                      color: Color(0xFFEC407A),
                    ),
                  ],
                ),
              ),
              // 周りに浮かぶハートと肉球の装飾
              const Positioned(
                top: 8,
                right: 16,
                child: Icon(
                  Icons.favorite,
                  size: 28,
                  color: Color(0xFFF06292),
                ),
              ),
              const Positioned(
                top: 26,
                left: 14,
                child: Icon(
                  Icons.pets,
                  size: 26,
                  color: Color(0xFFEC407A),
                ),
              ),
              const Positioned(
                bottom: 14,
                right: 22,
                child: Icon(
                  Icons.auto_awesome,
                  size: 24,
                  color: Color(0xFFFFA726),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // なでなで状態であることを示すバッジ
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFFFE0E6).withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.pets,
                size: 15,
                color: Color(0xFFD81B60),
              ),
              SizedBox(width: 6),
              Text(
                'なでなでされた写真（ダミー）',
                style: TextStyle(
                  color: Color(0xFFAD1457),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 投稿の右側に並べる丸いアクションボタン（「なでなで」「保存」で共通利用）
class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.iconColor,
    required this.buttonColor,
    required this.label,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color buttonColor;
  final String label;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: buttonColor,
          shape: const CircleBorder(),
          elevation: 2,
          child: IconButton(
            onPressed: onTap,
            tooltip: tooltip,
            icon: Icon(icon, color: iconColor, size: 28),
            padding: const EdgeInsets.all(12),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4E342E),
            ),
          ),
        ),
      ],
    );
  }
}
