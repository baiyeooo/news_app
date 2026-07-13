// =====================================================
// main.dart — 应用入口文件
// 职责：创建全局状态实例，启动 Flutter App
// 面试要点：runApp 入口、全局状态注入、平台兜底
//
// 鸿蒙适配说明：
// Flutter 3.44.6 通过 OpenHarmony 社区适配层支持鸿蒙系统。
// 在鸿蒙设备上运行时，Flutter Engine 会自动调用 OHOS 的原生
// 渲染管道（基于 ArkUI 的嵌入方案），Dart 业务代码无需任何修改。
// 如需鸿蒙原生能力（如华为账号登录、华为支付），可通过
// MethodChannel 与 Native 侧通信，具体参考：
// https://gitee.com/openharmony-sig/flutter_flutter
// =====================================================

import 'package:flutter/material.dart';
import 'app.dart';
import 'state/app_state.dart';

void main() {
  // ─── 绑定 Flutter 框架到平台引擎 ───
  WidgetsFlutterBinding.ensureInitialized();

  // ─── 创建全局状态实例（单例） ───
  // 页面间通过构造函数传递该实例，实现数据共享
  final appState = AppState();

  // ─── 启动应用，注入 AppState ───
  runApp(NewsApp(appState: appState));
}
