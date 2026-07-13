// =====================================================
// news_card.dart — 资讯卡片组件（增强版）
// 新增：收藏星标指示器
// 职责：渲染单条资讯的卡片视图，处理点击交互
// 面试要点：提取公共组件，减少重复代码
// =====================================================

import 'package:flutter/material.dart';
import '../models/news_item.dart';

class NewsCard extends StatelessWidget {
  final NewsItem news;
  final VoidCallback onTap;

  /// 是否显示收藏标记（从 AppState 传入）
  final bool isFavorite;

  const NewsCard({
    super.key,
    required this.news,
    required this.onTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      elevation: 1.5,
      shadowColor: colorScheme.shadow.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: onTap,
        splashColor: colorScheme.primary.withValues(alpha: 0.12),
        highlightColor: colorScheme.primary.withValues(alpha: 0.05),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 顶栏：分类标签 + 收藏图标 + 发布时间 ──
              _buildHeader(colorScheme),
              const SizedBox(height: 10),

              // ── 标题 ──
              Text(
                news.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // ── 摘要 ──
              Text(
                news.summary,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // ── 底部 ──
              _buildFooter(colorScheme, theme),
            ],
          ),
        ),
      ),
    );
  }

  /// 头部：分类 + 收藏 + 时间
  Widget _buildHeader(ColorScheme colorScheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 分类 Chip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: _getCategoryColor(news.category, colorScheme)
                .withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            news.category,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: _getCategoryColor(news.category, colorScheme),
            ),
          ),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── 收藏星标 ──
            if (isFavorite)
              Icon(Icons.star, size: 16, color: Colors.amber[700])
            else
              Icon(Icons.star_border, size: 16,
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.3)),
            const SizedBox(width: 8),
            // 时间
            Text(
              news.publishTime,
              style: TextStyle(
                fontSize: 12,
                color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFooter(ColorScheme colorScheme, ThemeData theme) {
    return Row(
      children: [
        Icon(Icons.person_outline, size: 15,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6)),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            news.author,
            style: theme.textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Icon(Icons.chevron_right, size: 18,
            color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4)),
      ],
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
}
