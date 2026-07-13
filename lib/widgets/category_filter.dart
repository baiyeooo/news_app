// =====================================================
// category_filter.dart — 分类筛选 Chip 栏
// 职责：水平可滚动的分类标签，点击后筛选资讯列表
// 面试要点：FilterChip M3 组件、状态提升、回调模式
// =====================================================

import 'package:flutter/material.dart';

/// 分类数据模型
class CategoryOption {
  final String label;
  final IconData icon;

  const CategoryOption({required this.label, required this.icon});
}

/// 内置 5 个分类选项
const List<CategoryOption> kCategories = [
  CategoryOption(label: '全部', icon: Icons.all_inclusive),
  CategoryOption(label: '科技', icon: Icons.computer),
  CategoryOption(label: '财经', icon: Icons.trending_up),
  CategoryOption(label: '体育', icon: Icons.sports_soccer),
  CategoryOption(label: '娱乐', icon: Icons.movie),
];

/// 分类筛选组件
/// [selectedCategory] 当前选中分类
/// [onCategoryChanged] 当用户点击新分类时回调
class CategoryFilter extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategoryChanged;

  const CategoryFilter({
    super.key,
    required this.selectedCategory,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: kCategories.map((cat) {
          final isSelected = selectedCategory == cat.label;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(cat.label),
              avatar: Icon(cat.icon, size: 18),
              selected: isSelected,
              onSelected: (_) => onCategoryChanged(cat.label),
              selectedColor: colorScheme.secondaryContainer,
              checkmarkColor: colorScheme.onSecondaryContainer,
              labelStyle: TextStyle(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? colorScheme.onSecondaryContainer
                    : colorScheme.onSurfaceVariant,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              side: BorderSide(
                color: isSelected
                    ? Colors.transparent
                    : colorScheme.outlineVariant,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
