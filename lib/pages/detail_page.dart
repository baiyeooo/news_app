// =====================================================
// detail_page.dart — 资讯详情页（增强版）
// 新增：收藏切换 / 阅读历史记录 / 相关推荐
// 面试要点：ChangeNotifier 状态同步、数据筛选、Hero 预留
// =====================================================

import 'package:flutter/material.dart';
import '../data/mock_news.dart';
import '../models/news_item.dart';
import '../state/app_state.dart';

class DetailPage extends StatefulWidget {
  final NewsItem news;
  final AppState appState;

  const DetailPage({
    super.key,
    required this.news,
    required this.appState,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  void initState() {
    super.initState();
    // ─── 进入详情页自动记录阅读历史 ───
    widget.appState.addHistory(widget.news);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final news = widget.news;
    final appState = widget.appState;

    // ─── 同类推荐（取同分类非自身的前 3 条） ───
    final related = mockNewsList
        .where((n) => n.category == news.category && n.id != news.id)
        .take(3)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(news.category, style: theme.textTheme.titleMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
          tooltip: '返回',
        ),
        actions: [
          // ─── 收藏按钮（真实切换） ───
          ListenableBuilder(
            listenable: appState,
            builder: (context, _) {
              final isFav = appState.isFavorite(news.id);
              return IconButton(
                icon: Icon(
                  isFav ? Icons.bookmark : Icons.bookmark_border,
                  color: isFav ? Colors.amber[700] : null,
                ),
                onPressed: () {
                  appState.toggleFavorite(news.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                          isFav ? '已取消收藏' : '已加入收藏'),
                      duration: const Duration(seconds: 1),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                tooltip: isFav ? '取消收藏' : '收藏',
              );
            },
          ),
          // ─── 分享 ───
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('分享链接已复制到剪贴板'),
                  duration: Duration(seconds: 1),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            tooltip: '分享',
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── 分类 Chip ──
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: _getCategoryColor(news.category, colorScheme)
                    .withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                news.category,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: _getCategoryColor(news.category, colorScheme),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── 标题 ──
            Text(
              news.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 16),

            // ── 作者 + 时间 ──
            Row(
              children: [
                Icon(Icons.person_outline, size: 16,
                    color: colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.6)),
                const SizedBox(width: 4),
                Text(news.author,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: colorScheme.onSurfaceVariant)),
                const SizedBox(width: 16),
                Icon(Icons.access_time, size: 16,
                    color: colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.6)),
                const SizedBox(width: 4),
                Text(news.publishTime,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: colorScheme.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 20),

            Divider(color: colorScheme.outlineVariant, height: 1),
            const SizedBox(height: 20),

            // ── 正文 ──
            SelectableText(
              news.content,
              style: theme.textTheme.bodyLarge?.copyWith(
                height: 1.8,
                letterSpacing: 0.2,
              ),
            ),

            const SizedBox(height: 40),

            // ── 声明 ──
            Center(
              child: Text(
                '—— 仅供学习参考 ——',
                style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant
                        .withValues(alpha: 0.4)),
              ),
            ),
            const SizedBox(height: 32),

            // ─── 相关推荐 ───
            if (related.isNotEmpty) ...[
              Divider(color: colorScheme.outlineVariant, height: 1),
              const SizedBox(height: 16),
              Text(
                '相关推荐',
                style: theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              ...related.map((r) => _buildRelatedCard(r, theme, colorScheme)),
            ],

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  /// 相关推荐小卡片
  Widget _buildRelatedCard(
      NewsItem item, ThemeData theme, ColorScheme colorScheme) {
    return Card(
      elevation: 0,
      color: colorScheme.surfaceContainerLow,
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(_getCategoryIcon(item.category),
            color: _getCategoryColor(item.category, colorScheme)),
        title: Text(item.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium
                ?.copyWith(fontWeight: FontWeight.w500)),
        subtitle: Text('${item.author} · ${item.publishTime}',
            style: theme.textTheme.bodySmall),
        trailing: const Icon(Icons.chevron_right, size: 18),
        onTap: () {
          // ─── 跳转到推荐文章详情 ───
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  DetailPage(news: item, appState: widget.appState),
            ),
          );
        },
      ),
    );
  }

  Color _getCategoryColor(String category, ColorScheme colorScheme) {
    switch (category) {
      case '科技': return Colors.blue;
      case '财经': return Colors.orange;
      case '体育': return Colors.green;
      case '娱乐': return Colors.purple;
      default: return colorScheme.primary;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case '科技': return Icons.computer;
      case '财经': return Icons.trending_up;
      case '体育': return Icons.sports_soccer;
      case '娱乐': return Icons.movie;
      default: return Icons.article;
    }
  }
}
