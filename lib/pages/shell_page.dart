// =====================================================
// shell_page.dart — 底部 Tab 导航壳页面
// 职责：管理三个 Tab 页面切换，传递 AppState
// 核心优化：IndexedStack 保持页面状态，无卡顿
// =====================================================

import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ShellPage extends StatefulWidget {
  final AppState appState;

  const ShellPage({super.key, required this.appState});

  @override
  State<ShellPage> createState() => _ShellPageState();
}

class _ShellPageState extends State<ShellPage> {
  int _currentIndex = 0;

  /// 三个子页面 — 传入 AppState 实现状态共享
  late final List<Widget> _pages = [
    HomePage(appState: widget.appState),
    const _ExploreTabPlaceholder(),
    ProfilePage(appState: widget.appState),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        animationDuration: const Duration(milliseconds: 300),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        backgroundColor: Theme.of(context).colorScheme.surface,
        indicatorColor: Theme.of(context).colorScheme.secondaryContainer,

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: '首页',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: '发现',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: '个人中心',
          ),
        ],
      ),
    );
  }
}

/// 第二个 Tab — "发现" 占位页
/// 引导用户使用搜索功能发现内容
class _ExploreTabPlaceholder extends StatelessWidget {
  const _ExploreTabPlaceholder();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '发现',
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.explore_outlined, size: 72,
                  color: colorScheme.primary.withValues(alpha: 0.4)),
              const SizedBox(height: 24),
              Text('在首页搜索感兴趣的资讯',
                  style: theme.textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant)),
              const SizedBox(height: 8),
              Text('使用顶部分类标签快速筛选内容',
                  style: theme.textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.6))),
            ],
          ),
        ),
      ),
    );
  }
}
