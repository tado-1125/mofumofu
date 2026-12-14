import 'package:material_ui/material_ui.dart';

/// 1日1匹のもふもふ動物データを表すモデルクラス
///
/// 「生成日」「通常時の画像」「なでなで時の画像」などを1つにまとめます。
/// 将来的にローカル保存やFirebase連携をするときも、このクラスをベースに使えます。
class MofumofuEntry {
  MofumofuEntry({
    required this.id,
    required DateTime generatedDate,
    required this.name,
    required this.species,
    required this.description,
    required this.reactionText,
    this.isFantasy = false,
    this.normalImageAsset,
    this.pettedImageAsset,
    this.backgroundColor = const Color(0xFFF5E6D8),
    this.accentColor = const Color(0xFFEAD2BE),
  }) : generatedDate = DateTime(
         generatedDate.year,
         generatedDate.month,
         generatedDate.day,
       );

  /// 動物データを識別するためのID
  final String id;

  /// 生成された日付（時刻は切り捨てて年月日だけを保持する）
  final DateTime generatedDate;

  /// もふもふ動物の名前（例：「もふまる」）
  final String name;

  /// 動物の種類（実在の動物・架空の動物のどちらでもOK）
  final String species;

  /// 動物についてのやさしい紹介文
  final String description;

  /// なでなでされたときに表示するリアクションの言葉
  final String reactionText;

  /// 架空の動物かどうか（true: 架空の動物, false: 実在の動物）
  final bool isFantasy;

  /// 通常時の画像アセットパス（例：'assets/images/cat_normal.png'）
  /// 画像が未設定のときは温かみのある仮イラストを表示します。
  final String? normalImageAsset;

  /// なでなでされている時の画像アセットパス
  final String? pettedImageAsset;

  /// 画像の背景やフォールバック表示に使うメインカラー
  final Color backgroundColor;

  /// 画像の背景やフォールバック表示に使うアクセントカラー
  final Color accentColor;

  /// 日付を 'YYYY-MM-DD' 形式の文字列にしたキー（カレンダー検索・保存用）
  String get dateKey => formatDateKey(generatedDate);

  /// DateTime を 'YYYY-MM-DD' 形式に変換する共通ヘルパー
  static String formatDateKey(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$year-$month-$day';
  }

  /// DateTime を「2026年12月15日（火）」のような日本語表示にするヘルパー
  static String formatJapaneseDate(DateTime date) {
    const weekdays = ['月', '火', '水', '木', '金', '土', '日'];
    final weekday = weekdays[date.weekday - 1];
    return '${date.year}年${date.month}月${date.day}日（$weekday）';
  }
}
