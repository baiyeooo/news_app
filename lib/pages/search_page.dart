// =====================================================
// search_page.dart — 全屏搜索页面
// 实现：SearchDelegate 标准搜索流程（Flutter 3.44 API）
// 面试要点：SearchDelegate 生命周期、搜索建议、结果列表
// =====================================================

import 'package:flutter/material.dart';
import '../data/mock_news.dart';
import '../models/news_item.dart';
import '../state/app_state.dart';
import 'detail_page.dart';

/// 搜索代理，管理搜索 UI 的三个阶段
class NewsSearchDelegate extends SearchDelegate<String> {
  final AppState appState;

  NewsSearchDelegate({required this.appState})
      : super(searchFieldLabel: '搜索资讯');

  // ─── 搜索框左侧按钮（返回箭头） ───
  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, ''),
    );
  }

  // ─── 搜索框右侧按钮（清除） ───
  @override
  List<Widget> buildActions(BuildContext context) {
    if (query.isEmpty) return [];
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
          showSuggestions(context);
        },
      ),
    ];
  }

  // ─── 搜索建议（实时输入时触发） ───
  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) return _buildSearchHistory(context);

    final suggestions = _search(query);
    if (suggestions.isEmpty) {
      return Center(
        child: Text('未找到匹配的资讯',
            style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant)),
      );
    }

    return _buildResultWidget(context, suggestions);
  }

  // ─── 提交搜索后展示结果 ───
  @override
  Widget buildResults(BuildContext context) {
    appState.addSearchTerm(query);
    final results = _search(query);

    if (results.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off, size: 64,
                color: Theme.of(context)
                    .colorScheme
                    .onSurfaceVariant
                    .withValues(alpha: 0.3)),
            const SizedBox(height: 16),
            Text('未找到匹配 " $query " 的资讯'),
          ],
        ),
      );
    }

    return _buildResultWidget(context, results);
  }

  // ─── 搜索逻辑 ───
  List<NewsItem> _search(String term) {
    return mockNewsList
        .where((n) =>
            n.title.toLowerCase().contains(term.toLowerCase()) ||
            n.summary.toLowerCase().contains(term.toLowerCase()))
        .toList();
  }

  // ─── 搜索历史 UI ───
  Widget _buildSearchHistory(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final history = appState.searchHistory;

    if (history.isEmpty) {
      return Center(
        child: Text('输入关键词搜索资讯',
            style: TextStyle(color: colorScheme.onSurfaceVariant)),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('搜索历史',
                  style: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: colorScheme.onSurfaceVariant)),
              TextButton(
                onPressed: () {
                  appState.clearSearchHistory();
                  showSuggestions(context);
                },
                child: const Text('清空'),
              ),
            ],
          ),
        ),
        ...history.map((term) => ListTile(
              leading: const Icon(Icons.history),
              title: Text(term),
              onTap: () {
                query = term;
                showResults(context);
              },
            )),
      ],
    );
  }

  // ─── 搜索结果 Widget ───
  Widget _buildResultWidget(BuildContext context, List<NewsItem> results) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text('找到 ${results.length} 条结果',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: colorScheme.onSurfaceVariant)),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: results.length,
            padding: const EdgeInsets.only(bottom: 24),
            itemBuilder: (context, index) {
              final news = results[index];
              return ListTile(
                title: Text(news.title,
                    maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('${news.category} · ${news.author}'),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  close(context, news.id);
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
          ),
        ),
      ],
    );
  }
}
