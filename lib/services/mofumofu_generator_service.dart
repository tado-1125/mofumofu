import 'package:mofumofu_diary/models/mofumofu_entry.dart';

/// もふもふ動物を生成するサービスの設計図（抽象クラス）
///
/// Step 6 で仮の生成処理を実装し、
/// Step 8 でサーバー経由の AI 画像生成 API 連携に差し替えられるようにしています。
/// ※ APIキーは Flutter 側には書かず、将来のバックエンド側で管理します。
abstract class MofumofuGeneratorService {
  /// 指定した日付のもふもふ動物を1匹生成する
  Future<MofumofuEntry> generateForDate(DateTime date);
}

/// 画面構成の確認用（Step 6 で本格的な仮生成ロジックへ拡張予定）
class StubMofumofuGeneratorService implements MofumofuGeneratorService {
  @override
  Future<MofumofuEntry> generateForDate(DateTime date) async {
    throw UnimplementedError('仮の生成処理は Step 6 で実装予定です');
  }
}
