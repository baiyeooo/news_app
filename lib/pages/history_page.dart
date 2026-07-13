// =====================================================
// history_page.dart — 阅读历史页
// 职责：按时间倒序展示已读资讯，支持清空和再次阅读
// 面试要点：ChangeNotifier 驱动列表、滑动删除扩展能力
// =====================================================

import 'package:flutter/material.dart';
import '../state/app_state.dart';
import 'detail_page.dart';

class HistoryPage extends StatelessWidget {
  final AppState appState;

  const HistoryPage({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '阅读历史',
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        actions: [
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              if (appState.history.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('清空阅读历史'),
                      content: const Text('确定要清空所有阅读记录吗？'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('取消'),
                        ),
                        TextButton(
                          onPressed: () {
                            appState.clearHistory();
                            Navigator.pop(ctx);
                          },
                          child: const Text('确定'),
                        ),
                      ],
                    ),
                  );
                },
                tooltip: '清空历史',
              );
            },
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final history = appState.history;

          if (history.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.history, size: 64,
                      color: colorScheme.onSurfaceVariant
                          .withValues(alpha: 0.3)),
                  const SizedBox(height: 16),
                  Text('暂无阅读记录',
                      style: theme.textTheme.bodyLarge?.copyWith(
                          color: colorScheme.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Text('浏览资讯后会自动记录',
                      style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant
                              .withValues(alpha: 0.6))),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: history.length,
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            itemBuilder: (context, index) {
              final entry = history[index];
              return Card(
                elevation: 0.5,
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colorScheme.secondaryContainer,
                    radius: 18,
                    child: Text(
                      entry.news.category[0],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                  title: Text(entry.news.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500)),
                  subtitle: Text(
                    '${entry.formattedTime} · ${entry.news.author}',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: const Icon(Icons.chevron_right, size: 18),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPage(
                            news: entry.news, appState: appState),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
