import 'package:material_ui/material_ui.dart';

/// 「もふもふ日記」の共通カラーとテーマ設定
///
/// アイボリー・ベージュ・淡いブラウンを基調にした、
/// 社会人でも落ち着いて使える温かみのある配色をまとめています。
class AppTheme {
  /// 背景のアイボリー
  static const Color ivory = Color(0xFFFDF8F2);

  /// カードやバーに使うやさしいベージュ
  static const Color beige = Color(0xFFF4E9DC);

  /// 少し濃いめのサンドベージュ（枠線や区切り線用）
  static const Color warmSand = Color(0xFFE5D4C3);

  /// メインの淡いブラウン（ボタンやアクセント）
  static const Color softBrown = Color(0xFF8C6D5E);

  /// 文字用の落ち着いたダークブラウン
  static const Color deepBrown = Color(0xFF4A372F);

  /// サブテキスト用のやわらかいブラウン
  static const Color mutedBrown = Color(0xFF7D685E);

  /// なでなで演出用のやさしいコーラルピンク
  static const Color warmPink = Color(0xFFD96B83);

  /// なでなで演出用の淡いピンク背景
  static const Color softPink = Color(0xFFFFECEF);

  /// アプリ全体に適用する ThemeData
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: ivory,
      colorScheme: ColorScheme.fromSeed(
        seedColor: softBrown,
        surface: ivory,
        primary: softBrown,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: ivory,
        foregroundColor: deepBrown,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: deepBrown,
          letterSpacing: 0.8,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: warmSand),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: softBrown,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFFFFFCF8),
        indicatorColor: beige,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected ? deepBrown : mutedBrown,
          );
        }),
      ),
    );
  }
}
