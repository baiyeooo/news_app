// =====================================================
// app.dart — MaterialApp 根组件
// 职责：接收 AppState，配置 M3 主题和路由
// 面试要点：全局状态驱动主题、ListenableBuilder 局部刷新
// =====================================================

import 'package:flutter/material.dart';
import 'pages/shell_page.dart';
import 'state/app_state.dart';

/// 资讯 App 的根 Widget
class NewsApp extends StatelessWidget {
  final AppState appState;

  const NewsApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    // ─── 使用 ListenableBuilder 监听 AppState 变化 ───
    // 仅 themeMode 变化时重建 MaterialApp，不影响子页面
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: '资讯 App',
          debugShowCheckedModeBanner: false,

          // ─── 主题模式由 AppState 控制 ───
          themeMode: appState.themeMode,

          // ─── 亮色 M3 主题 ───
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.blue,
            brightness: Brightness.light,
            appBarTheme: const AppBarTheme(
              centerTitle: false,
              scrolledUnderElevation: 1,
            ),
            cardTheme: CardThemeData(
              elevation: 1.5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),

          // ─── 暗色 M3 主题 ───
          darkTheme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.blue,
            brightness: Brightness.dark,
            appBarTheme: const AppBarTheme(
              centerTitle: false,
              scrolledUnderElevation: 1,
            ),
            cardTheme: CardThemeData(
              elevation: 1.5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),

          // ─── 路由 ───
          initialRoute: '/',
          routes: {
            '/': (_) => ShellPage(appState: appState),
          },
          onUnknownRoute: (_) => MaterialPageRoute(
            builder: (_) => ShellPage(appState: appState),
          ),
        );
      },
    );
  }
}
