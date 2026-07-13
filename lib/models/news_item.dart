// =====================================================
// NewsItem — 资讯数据模型
// 描述：单条资讯的核心数据结构，所有页面基于此模型渲染
// Flutter 3.44.6 官方组件实现，兼容 Android/iOS/Web/鸿蒙
// =====================================================

class NewsItem {
  /// 唯一标识符
  final String id;

  /// 资讯标题（卡片和详情页共用）
  final String title;

  /// 摘要文本（仅卡片列表展示）
  final String summary;

  /// 正文内容（详情页渲染，支持多段落用 \n 分隔）
  final String content;

  /// 来源/作者名称
  final String author;

  /// 发布时间，格式化字符串，如 "2026-07-13 10:30"
  final String publishTime;

  /// 资讯分类：科技 / 财经 / 体育 / 娱乐
  final String category;

  const NewsItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.content,
    required this.author,
    required this.publishTime,
    required this.category,
  });

  /// 从 JSON Map 构造 NewsItem
  /// 用于未来对接后端 API 时复用
  factory NewsItem.fromJson(Map<String, dynamic> json) {
    return NewsItem(
      id: json['id'] as String,
      title: json['title'] as String,
      summary: json['summary'] as String,
      content: json['content'] as String,
      author: json['author'] as String,
      publishTime: json['publishTime'] as String,
      category: json['category'] as String,
    );
  }

  /// 转为 JSON Map，用于序列化存储或网络传输
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'summary': summary,
      'content': content,
      'author': author,
      'publishTime': publishTime,
      'category': category,
    };
  }
}
