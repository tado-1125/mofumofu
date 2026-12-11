import 'package:material_ui/material_ui.dart';

/// 動物の種類を表す列挙型（enum）
///
/// フィルター機能や投稿のラベル表示で使います。
enum AnimalType {
  cat('猫'),
  dog('犬'),
  rabbit('うさぎ'),
  other('その他');

  const AnimalType(this.label);

  /// 画面に表示する日本語の名前
  final String label;
}

/// 1件の投稿データを表すクラス
///
/// 今はダミーデータ用ですが、将来バックエンドとつなぐときも
/// このクラスをベースに拡張できます。
class Post {
  Post({
    required this.id,
    required this.animalType,
    required this.authorName,
    required this.caption,
    required this.backgroundColor,
    required this.accentColor,
    required this.icon,
    required this.petCount,
    required this.pettedReaction,
    this.isPetted = false,
    this.isSaved = false,
  });

  /// 投稿を識別するためのID
  final String id;

  /// 動物の種類（猫・犬・うさぎ・その他）
  final AnimalType animalType;

  /// 投稿者の名前
  final String authorName;

  /// 投稿に添えるコメント（キャプション）
  final String caption;

  /// ダミー写真の背景色（メイン）
  final Color backgroundColor;

  /// ダミー写真の背景色（グラデーション用のアクセント）
  final Color accentColor;

  /// ダミー写真の中央に表示するアイコン
  final IconData icon;

  /// なでなでされた回数
  int petCount;

  /// なでなでされたときに表示するリアクションのセリフ
  final String pettedReaction;

  /// 自分が「なでなで」を押しているかどうか
  bool isPetted;

  /// 自分が「保存」を押しているかどうか
  bool isSaved;
}
