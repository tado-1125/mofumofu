import 'package:flutter_test/flutter_test.dart';
import 'package:mofumofu_diary/main.dart';

/// 起動時のタイトル画面（SplashScreen）が自動でホーム画面へ切り替わるまで進めるヘルパー
Future<void> _passSplashScreen(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('起動時にタイトル画面が表示され、自動でホーム画面へ切り替わる', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MofumofuDiaryApp());

    // 起動直後はタイトルとコンセプト文が表示されている
    expect(find.text('もふもふ日記'), findsOneWidget);
    expect(find.text('一日一匹、ちいさな幸せ。'), findsOneWidget);

    // 約2秒待つと自動でホーム画面へ切り替わる
    await _passSplashScreen(tester);
    expect(find.text('今日のもふもふに会いに行こう'), findsOneWidget);
  });

  testWidgets('下部ナビゲーションでホーム・生成・カレンダーの3画面を切り替えられる', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MofumofuDiaryApp());
    await _passSplashScreen(tester);

    // 初期表示はホーム画面（未生成のため生成ボタンが表示されている）
    expect(find.text('今日のもふもふを生成する'), findsOneWidget);

    // ホームの「今日のもふもふを生成する」ボタンで生成タブへ移動できる
    await tester.tap(find.text('今日のもふもふを生成する'));
    await tester.pump();
    expect(find.text('もふもふ生成'), findsOneWidget);

    // 下部ナビゲーションで「カレンダー」タブへ移動できる
    await tester.tap(find.text('カレンダー'));
    await tester.pump();
    expect(find.text('日めくりカレンダー'), findsOneWidget);

    // 「ホーム」タブへ戻れる
    await tester.tap(find.text('ホーム'));
    await tester.pump();
    expect(find.text('今日のもふもふに会いに行こう'), findsOneWidget);
  });
}
