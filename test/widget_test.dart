import 'package:flutter_test/flutter_test.dart';
import 'package:news_app/app.dart';
import 'package:news_app/state/app_state.dart';

void main() {
  testWidgets('App renders bottom navigation bar', (WidgetTester tester) async {
    final appState = AppState();
    await tester.pumpWidget(NewsApp(appState: appState));
    await tester.pumpAndSettle();

    // 验证底部导航栏渲染（v2.0 标签）
    expect(find.text('首页'), findsOneWidget);
    expect(find.text('发现'), findsOneWidget);
    expect(find.text('个人中心'), findsOneWidget);
  });
}
