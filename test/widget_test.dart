import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mofumofu_diary/main.dart';

void main() {
  testWidgets('ホーム画面の表示・フィルター・なでなで/保存・タブ切り替えが動作する', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MofumofuDiaryApp());

    // 初期表示：ホーム画面のタイトルと最初の投稿（通常写真）が表示されている
    expect(find.text('もふもふ日記'), findsOneWidget);
    expect(find.text('みけねこ日和'), findsOneWidget);
    expect(find.text('猫のもふもふ写真（ダミー）'), findsOneWidget);

    // 「なでなで」ボタン（肉球マーク）を押すとカウントが増え、なでなでされた写真に切り替わる
    expect(find.text('128'), findsOneWidget);
    await tester.tap(find.byTooltip('なでなで'));
    await tester.pumpAndSettle();
    expect(find.text('129'), findsOneWidget);
    expect(find.text('なでなでされた写真（ダミー）'), findsOneWidget);
    expect(find.text('ゴロゴロ…気持ちいいにゃ〜'), findsOneWidget);

    // もう一度「なでなで」ボタンを押すと元の写真に戻る
    await tester.tap(find.byTooltip('なでなで'));
    await tester.pumpAndSettle();
    expect(find.text('128'), findsOneWidget);
    expect(find.text('猫のもふもふ写真（ダミー）'), findsOneWidget);

    // 「保存」ボタンを押すと「保存済み」に切り替わる
    expect(find.text('保存'), findsOneWidget);
    await tester.tap(find.byTooltip('保存'));
    await tester.pump();
    expect(find.text('保存済み'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark), findsOneWidget);

    // フィルターボタン「犬」を押すと犬の投稿に切り替わる
    await tester.tap(find.text('犬'));
    await tester.pump();
    expect(find.text('しばいぬ散歩部'), findsOneWidget);

    // 下部ナビゲーションで「マップ」タブに切り替えると「準備中」が表示される
    await tester.tap(find.text('マップ'));
    await tester.pump();
    expect(find.text('準備中'), findsOneWidget);

    // 下部ナビゲーションで「投稿」タブに切り替えても「準備中」が表示される
    await tester.tap(find.text('投稿'));
    await tester.pump();
    expect(find.text('準備中'), findsOneWidget);
  });
}
