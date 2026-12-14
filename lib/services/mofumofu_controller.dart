import 'package:flutter/foundation.dart';
import 'package:mofumofu_diary/models/mofumofu_entry.dart';
import 'package:mofumofu_diary/services/mofumofu_generator_service.dart';
import 'package:mofumofu_diary/services/mofumofu_storage_service.dart';

/// アプリ全体のもふもふデータとルール（ビジネスロジック）を管理するクラス
///
/// Flutter標準の ChangeNotifier を使って、データが変わったときに
/// ホーム画面・生成画面・カレンダー画面へ自動で通知します。
class MofumofuController extends ChangeNotifier {
  MofumofuController({
    required this.storageService,
    required this.generatorService,
    DateTime? Function()? nowProvider,
  }) : _nowProvider = nowProvider ?? DateTime.now;

  final MofumofuStorageService storageService;
  final MofumofuGeneratorService generatorService;
  final DateTime? Function() _nowProvider;

  /// 日付キー（'YYYY-MM-DD'）ごとにもふもふ動物を保持するマップ
  final Map<String, MofumofuEntry> _entriesByDate = {};

  /// 現在生成中かどうか
  bool _isGenerating = false;

  /// 直近のエラーメッセージ（エラーがなければ null）
  String? _errorMessage;

  bool get isGenerating => _isGenerating;
  String? get errorMessage => _errorMessage;

  /// 今日の日付（時刻を切り捨てた年月日）
  DateTime get today {
    final now = _nowProvider() ?? DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  /// 本日のもふもふ動物（まだ生成していない場合は null）
  MofumofuEntry? get todayEntry => entryForDate(today);

  /// 本日すでに1匹生成済みかどうか（一日一匹の制限チェック用）
  bool get hasGeneratedToday => todayEntry != null;

  /// 指定した日付のもふもふ動物を返す（生成していない日は null）
  MofumofuEntry? entryForDate(DateTime date) {
    return _entriesByDate[MofumofuEntry.formatDateKey(date)];
  }

  /// 保存済みの全データを読み込む
  Future<void> loadEntries() async {
    final entries = await storageService.loadAll();
    _entriesByDate
      ..clear()
      ..addEntries(entries.map((entry) => MapEntry(entry.dateKey, entry)));
    notifyListeners();
  }

  /// 本日のもふもふ動物を生成する
  ///
  /// すでに本日生成済みの場合は何もしません。
  /// 生成に失敗した場合は保存しないため、その日の生成枠は消費されません。
  Future<MofumofuEntry?> generateToday() async {
    if (hasGeneratedToday || _isGenerating) {
      return todayEntry;
    }

    _isGenerating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final entry = await generatorService.generateForDate(today);
      await storageService.save(entry);
      _entriesByDate[entry.dateKey] = entry;
      return entry;
    } catch (error) {
      _errorMessage = 'もふもふの生成に失敗しました。もう一度お試しください。';
      return null;
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }
}
