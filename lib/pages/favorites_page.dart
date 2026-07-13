// =====================================================
// favorites_page.dart — 收藏列表页
// 职责：展示已收藏资讯，支持点击查看和取消收藏
// 面试要点：ChangeNotifier 驱动列表、空状态处理
// =====================================================

import 'package:flutter/material.dart';
import '../data/mock_news.dart';
import '../state/app_state.dart';
import '../widgets/news_card.dart';
import 'detail_page.dart';

class FavoritesPage extends StatelessWidget {
  final AppState appState;

  const FavoritesPage({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '我的收藏',
          style: theme.textTheme.headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, _) {
          final favItems = appState.getFavoriteItems(mockNewsList);

          if (favItems.isEmpty) {
            return _buildEmptyState(theme);
          }

          return ListView.builder(
            itemCount: favItems.length,
            padding: const EdgeInsets.only(top: 8, bottom: 24),
            itemBuilder: (context, index) {
              final news = favItems[index];
              return NewsCard(
                key: ValueKey(news.id),
                news: news,
                isFavorite: true,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          DetailPage(news: news, appState: appState),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.bookmark_border, size: 64,
              color: theme.colorScheme.onSurfaceVariant
                  .withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text('暂无收藏',
              style: theme.textTheme.bodyLarge
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text('在详情页点击书签图标即可收藏',
              style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant
                      .withValues(alpha: 0.6))),
        ],
      ),
    );
  }
}
