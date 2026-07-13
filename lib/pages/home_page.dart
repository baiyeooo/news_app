// =====================================================
// home_page.dart — 首页资讯列表（增强版）
// 新增：搜索栏 / 分类筛选 / 收藏状态显示
// 面试要点：ListView.builder + 筛选逻辑 + 搜索跳转
// =====================================================

import 'package:flutter/material.dart';
import '../data/mock_news.dart';
import '../models/news_item.dart';
import '../state/app_state.dart';
import '../widgets/news_card.dart';
import '../widgets/category_filter.dart';
import 'detail_page.dart';
import 'search_page.dart';

class HomePage extends StatefulWidget {
  final AppState appState;

  const HomePage({super.key, required this.appState});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<NewsItem> _filteredList = [];
  String _selectedCategory = '全部';

  @override
  void initState() {
    super.initState();
    _filteredList = List.from(mockNewsList);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _applyFilter();
  }

  /// 下拉刷新
  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(milliseconds: 800));
    setState(() {
      _filteredList = List.from(mockNewsList);
      _selectedCategory = '全部';
      _applyFilter();
    });
  }

  /// 按选中分类过滤列表
  void _applyFilter() {
    setState(() {
      if (_selectedCategory == '全部') {
        _filteredList = List.from(mockNewsList);
      } else {
        _filteredList = mockNewsList
            .where((n) => n.category == _selectedCategory)
            .toList();
      }
    });
  }

  /// 打开全屏搜索
  void _openSearch() {
    showSearch(
      context: context,
      delegate: NewsSearchDelegate(appState: widget.appState),
    );
  }

  /// 跳转详情
  void _navigateToDetail(NewsItem news) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DetailPage(news: news, appState: widget.appState),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '今日资讯',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        actions: [
          // ─── 搜索按钮 ───
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: _openSearch,
            tooltip: '搜索资讯',
          ),
        ],
      ),

      body: Column(
        children: [
          // ─── 搜索栏（点击进入全屏搜索） ───
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: InkWell(
              onTap: _openSearch,
              borderRadius: BorderRadius.circular(28),
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest
                      .withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search,
                        color: colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.6)),
                    const SizedBox(width: 8),
                    Text(
                      '搜索资讯关键词...',
                      style: TextStyle(
                        color: colorScheme.onSurfaceVariant
                            .withValues(alpha: 0.6),
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ─── 分类筛选 Chips ───
          CategoryFilter(
            selectedCategory: _selectedCategory,
            onCategoryChanged: (cat) {
              _selectedCategory = cat;
              _applyFilter();
            },
          ),

          // ─── 资讯列表 ───
          Expanded(
            child: RefreshIndicator(
              onRefresh: _handleRefresh,
              color: colorScheme.primary,
              child: _filteredList.isEmpty
                  ? _buildEmptyState(theme)
                  : ListenableBuilder(
                      listenable: widget.appState,
                      builder: (context, _) {
                        return ListView.builder(
                          itemCount: _filteredList.length,
                          padding:
                              const EdgeInsets.only(top: 4, bottom: 24),
                          itemBuilder: (context, index) {
                            final news = _filteredList[index];
                            return NewsCard(
                              key: ValueKey(news.id),
                              news: news,
                              isFavorite:
                                  widget.appState.isFavorite(news.id),
                              onTap: () => _navigateToDetail(news),
                            );
                          },
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 64,
              color: theme.colorScheme.onSurfaceVariant
                  .withValues(alpha: 0.3)),
          const SizedBox(height: 16),
          Text('暂无匹配资讯',
              style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text('试试其他分类或搜索',
              style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant
                      .withValues(alpha: 0.6))),
        ],
      ),
    );
  }
}
