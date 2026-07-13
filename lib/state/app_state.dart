// =====================================================
// app_state.dart — 全局状态管理
// 管理：收藏列表 / 阅读历史 / 深色模式 / 搜索历史
// 方案：ChangeNotifier + ListenableBuilder（纯 Flutter，零依赖）
// 面试要点：集中式状态管理、数据流向清晰、可扩展
// =====================================================

import 'package:flutter/material.dart';
import '../models/news_item.dart';

/// 全局应用状态，通过构造函数注入到各页面
/// 使用 ChangeNotifier 模式，配合 ListenableBuilder 实现局部刷新
class AppState extends ChangeNotifier {
  // ─── 主题模式 ───
  ThemeMode _themeMode = ThemeMode.system;
  ThemeMode get themeMode => _themeMode;

  // ─── 收藏（存 ID 集合，避免对象引用问题） ───
  final Set<String> _favoriteIds = {};
  Set<String> get favoriteIds => _favoriteIds;

  // ─── 阅读历史（最近 50 条，按访问时间倒序） ───
  final List<HistoryEntry> _history = [];
  List<HistoryEntry> get history => List.unmodifiable(_history);

  // ─── 搜索历史（最近 10 条关键词） ───
  final List<String> _searchHistory = [];
  List<String> get searchHistory => List.unmodifiable(_searchHistory);

  // ======================== 主题 ========================

  /// 设置主题模式
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  /// 切换亮/暗（用于 Switch）
  void toggleDarkMode(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  /// 当前是否为暗色模式
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // ======================== 收藏 ========================

  /// 切换收藏状态
  void toggleFavorite(String newsId) {
    if (_favoriteIds.contains(newsId)) {
      _favoriteIds.remove(newsId);
    } else {
      _favoriteIds.add(newsId);
    }
    notifyListeners();
  }

  /// 是否已收藏
  bool isFavorite(String newsId) => _favoriteIds.contains(newsId);

  /// 获取收藏数量
  int get favoriteCount => _favoriteIds.length;

  /// 按 ID 列表获取 NewsItem
  List<NewsItem> getFavoriteItems(List<NewsItem> allNews) {
    return allNews.where((n) => _favoriteIds.contains(n.id)).toList();
  }

  // ======================== 阅读历史 ========================

  /// 记录阅读（去重：同一文章移到最前）
  void addHistory(NewsItem news) {
    _history.removeWhere((e) => e.news.id == news.id);
    _history.insert(0, HistoryEntry(news: news, readAt: DateTime.now()));
    // 只保留最近 50 条
    if (_history.length > 50) {
      _history.removeRange(50, _history.length);
    }
    notifyListeners();
  }

  /// 清空阅读历史
  void clearHistory() {
    _history.clear();
    notifyListeners();
  }

  // ======================== 搜索历史 ========================

  /// 添加搜索词
  void addSearchTerm(String term) {
    _searchHistory.remove(term);
    _searchHistory.insert(0, term);
    if (_searchHistory.length > 10) {
      _searchHistory.removeRange(10, _searchHistory.length);
    }
    notifyListeners();
  }

  /// 清空搜索历史
  void clearSearchHistory() {
    _searchHistory.clear();
    notifyListeners();
  }
}

/// 阅读历史条目
class HistoryEntry {
  final NewsItem news;
  final DateTime readAt;

  const HistoryEntry({required this.news, required this.readAt});

  /// 格式化时间 "07-13 14:30"
  String get formattedTime {
    return '${readAt.month.toString().padLeft(2, '0')}-${readAt.day.toString().padLeft(2, '0')} '
        '${readAt.hour.toString().padLeft(2, '0')}:${readAt.minute.toString().padLeft(2, '0')}';
  }
}
