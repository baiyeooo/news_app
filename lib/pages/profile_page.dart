// =====================================================
// profile_page.dart — 个人中心（增强版）
// 新增：深色模式开关 / 收藏/历史真实导航 / 动态计数
// 面试要点：ThemeMode 切换、多页面导航、状态绑定
// =====================================================

import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'favorites_page.dart';
import 'history_page.dart';

class ProfilePage extends StatelessWidget {
  final AppState appState;

  const ProfilePage({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '个人中心',
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // ─── 用户头像 + 信息 ───
            _buildUserHeader(theme, colorScheme),

            const SizedBox(height: 32),

            // ─── 功能菜单（监听 AppState 更新计数） ───
            ListenableBuilder(
              listenable: appState,
              builder: (context, _) {
                return Column(
                  children: [
                    // 我的收藏 — 真实导航
                    _buildMenuItem(
                      icon: Icons.bookmark_outline,
                      title: '我的收藏',
                      subtitle:
                          '已收藏 ${appState.favoriteCount} 篇文章',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => FavoritesPage(
                                appState: appState),
                          ),
                        );
                      },
                      theme: theme,
                      colorScheme: colorScheme,
                    ),

                    // 阅读历史 — 真实导航
                    _buildMenuItem(
                      icon: Icons.history,
                      title: '阅读历史',
                      subtitle:
                          '共 ${appState.history.length} 条记录',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => HistoryPage(
                                appState: appState),
                          ),
                        );
                      },
                      theme: theme,
                      colorScheme: colorScheme,
                    ),

                    // ─── 深色模式开关 — 真实切换 ───
                    _buildSwitchItem(
                      icon: Icons.dark_mode_outlined,
                      title: '深色模式',
                      subtitle:
                          appState.isDarkMode ? '已开启' : '已关闭',
                      value: appState.isDarkMode,
                      onChanged: (v) => appState.toggleDarkMode(v),
                      theme: theme,
                      colorScheme: colorScheme,
                    ),

                    // 关于应用
                    _buildMenuItem(
                      icon: Icons.info_outline,
                      title: '关于应用',
                      subtitle: 'v2.0.0 · Flutter 3.44.6',
                      onTap: () => _showAboutDialog(context, theme),
                      theme: theme,
                      colorScheme: colorScheme,
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildUserHeader(ThemeData theme, ColorScheme colorScheme) {
    return Column(
      children: [
        CircleAvatar(
          radius: 40,
          backgroundColor: colorScheme.primaryContainer,
          child: Text(
            'U',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Flutter 开发者',
          style: theme.textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          'flutter.dev@example.com',
          style: theme.textTheme.bodySmall
              ?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }

  /// 普通菜单项
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required ThemeData theme,
    required ColorScheme colorScheme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Card(
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: EdgeInsets.zero,
        child: ListTile(
          leading: Icon(icon, color: colorScheme.primary),
          title: Text(title,
              style: theme.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.w500)),
          subtitle: Text(subtitle,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant)),
          trailing: Icon(Icons.chevron_right,
              color: colorScheme.onSurfaceVariant
                  .withValues(alpha: 0.4)),
          onTap: onTap,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  /// 带 Switch 的菜单项
  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required ThemeData theme,
    required ColorScheme colorScheme,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      child: Card(
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        margin: EdgeInsets.zero,
        child: SwitchListTile(
          secondary: Icon(icon, color: colorScheme.primary),
          title: Text(title,
              style: theme.textTheme.bodyLarge
                  ?.copyWith(fontWeight: FontWeight.w500)),
          subtitle: Text(subtitle,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant)),
          value: value,
          onChanged: onChanged,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  void _showAboutDialog(BuildContext ctx, ThemeData theme) {
    showDialog(
      context: ctx,
      builder: (context) => AlertDialog(
        title: const Text('关于资讯 App'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📱 资讯跨端 App'),
            SizedBox(height: 8),
            Text('版本：2.0.0'),
            Text('框架：Flutter 3.44.6'),
            Text('设计：Material 3'),
            SizedBox(height: 8),
            Text('功能：搜索 / 分类筛选 / 收藏 / 阅读历史 / 深色模式'),
            SizedBox(height: 8),
            Text('支持平台：Android / iOS / Web / Windows / 鸿蒙(社区适配)'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('确定'),
          ),
        ],
      ),
    );
  }
}
