import 'package:mofumofu_diary/models/mofumofu_entry.dart';

/// もふもふ動物の保存・読み込みを行うサービスの設計図（抽象クラス）
///
/// 最初はアプリ起動中だけ覚えるメモリ保存を使い、
/// Step 7 で端末への永続化（ファイル保存など）に差し替えられるようにしています。
abstract class MofumofuStorageService {
  /// 保存されているすべてのもふもふ動物データを読み込む
  Future<List<MofumofuEntry>> loadAll();

  /// 1匹分のもふもふ動物データを保存する
  Future<void> save(MofumofuEntry entry);
}

/// 開発初期用のメモリ内保存サービス（アプリを閉じるとリセットされる仮実装）
class InMemoryMofumofuStorageService implements MofumofuStorageService {
  final Map<String, MofumofuEntry> _store = {};

  @override
  Future<List<MofumofuEntry>> loadAll() async {
    return _store.values.toList();
  }

  @override
  Future<void> save(MofumofuEntry entry) async {
    _store[entry.dateKey] = entry;
  }
}
