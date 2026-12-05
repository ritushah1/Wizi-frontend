import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/app_text_styles.dart';

/// Common menu list item widget for submenu screens (48x48 icons)
/// NOT for main menu screen (which uses 40x40 icons)
class _CommonMenuListItem extends StatelessWidget {
  final String title;
  final String svgIcon;
  final VoidCallback onTap;
  final double width;

  const _CommonMenuListItem({
    required this.title,
    required this.svgIcon,
    required this.onTap,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(
          bottom: width * 0.025,
        ),
        padding: EdgeInsets.all(width * 0.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFC4C6D2).withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Row(
                children: [
                  SizedBox(
                    width: width * 0.11 * 1.5,
                    height: width * 0.11 * 1.5,
                    child: SvgPicture.asset(
                      svgIcon,
                      fit: BoxFit.contain,
                      allowDrawingOutsideViewBox: true,
                      colorFilter: const ColorFilter.mode(
                        AppColors.menuItemIconColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.005),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text(
                          title,
                          style: context.menuListItemTitle,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Icon(
                Icons.arrow_forward_ios,
                size: width * 0.04,
                color: const Color(0xFFBDBDBD),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Common menu grid item widget for submenu screens (48x48 icons)
/// NOT for main menu screen (which uses 40x40 icons)
class _CommonMenuGridItem extends StatelessWidget {
  final String title;
  final String svgIcon;
  final VoidCallback onTap;
  final double width;

  const _CommonMenuGridItem({
    required this.title,
    required this.svgIcon,
    required this.onTap,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: width * 0.20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: width * 0.11 * 1.5,
              height: width * 0.11 * 1.5,
              child: SvgPicture.asset(
                svgIcon,
                fit: BoxFit.contain,
                allowDrawingOutsideViewBox: true,
                colorFilter: const ColorFilter.mode(
                  AppColors.menuItemIconColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            Text(
              title,
              style: context.menuGridItemTitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Common menu builder that handles both list and grid views
/// Generic type T represents your menu item model (e.g., MeItem, AttendanceItem, etc.)
class CommonMenuBuilder<T> extends StatelessWidget {
  final List<T> items;
  final bool isListView;
  final double width;
  final String Function(T) getTitle;
  final String Function(T) getSvgIcon;
  final String Function(T) getRoute;
  final String Function(T) getPermissionName;

  const CommonMenuBuilder({
    super.key,
    required this.items,
    required this.isListView,
    required this.width,
    required this.getTitle,
    required this.getSvgIcon,
    required this.getRoute,
    required this.getPermissionName,
  });

  void _navigateToScreen(
    BuildContext context,
    T item,
  ) {
    Network().setCurrentMenuPermission(
          getPermissionName(item),
        );

    Navigator.pushNamed(
      context,
      getRoute(item),
    );
  }

  @override
  Widget build(BuildContext context) {
    return isListView ? _buildListView(context) : _buildGridView(context);
  }

  Widget _buildListView(BuildContext parentContext) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.04,
      ),
      itemCount: items.length,
      itemBuilder: (_, index) {
        final item = items[index];
        return _CommonMenuListItem(
          title: getTitle(item),
          svgIcon: getSvgIcon(item),
          onTap: () => _navigateToScreen(parentContext, item),
          width: width,
        );
      },
    );
  }

  Widget _buildGridView(BuildContext parentContext) {
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.04,
      ),
      children: [
        Wrap(
          spacing: width * 0.035,
          runSpacing: width * 0.025,
          children: items.map((item) {
            return _CommonMenuGridItem(
              title: getTitle(item),
              svgIcon: getSvgIcon(item),
              onTap: () => _navigateToScreen(parentContext, item),
              width: width,
            );
          }).toList(),
        ),
      ],
    );
  }
}

/// Common categorized menu builder that handles both list and grid views with categories
/// Generic type T represents your menu item model
class CommonCategorizedMenuBuilder<T> extends StatelessWidget {
  final Map<String, List<T>> categorizedItems;
  final bool isListView;
  final double width;
  final String Function(T) getTitle;
  final String Function(T) getSvgIcon;
  final String Function(T) getRoute;
  final String Function(T) getPermissionName;

  const CommonCategorizedMenuBuilder({
    super.key,
    required this.categorizedItems,
    required this.isListView,
    required this.width,
    required this.getTitle,
    required this.getSvgIcon,
    required this.getRoute,
    required this.getPermissionName,
  });

  void _navigateToScreen(
    BuildContext context,
    T item,
  ) {
    Network().setCurrentMenuPermission(
          getPermissionName(item),
        );

    Navigator.pushNamed(
      context,
      getRoute(item),
    );
  }

  Map<String, List<T>> _getFilteredCategories() {
    Map<String, List<T>> filtered = {};
    categorizedItems.forEach((category, items) {
      if (items.isNotEmpty) {
        filtered[category] = items;
      }
    });
    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return isListView ? _buildListView(context) : _buildGridView(context);
  }

  Widget _buildListView(BuildContext parentContext) {
    Map<String, List<T>> filteredCategories = _getFilteredCategories();

    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.04,
      ),
      itemCount: filteredCategories.length,
      itemBuilder: (_, categoryIndex) {
        String categoryName = filteredCategories.keys.elementAt(categoryIndex);
        List<T> items = filteredCategories[categoryName]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 0,
                bottom: width * 0.04,
                top: categoryIndex == 0 ? 0 : width * 0.05,
              ),
              child: Row(
                children: [
                  Container(
                    width: 3,
                    height: 16,
                    decoration: BoxDecoration(
                      color: AppColors.menuItemIconColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: width * 0.025),
                  Text(
                    categoryName,
                    style: parentContext.menuCategoryHeader,
                  ),
                ],
              ),
            ),
            ...items.map(
              (item) => _CommonMenuListItem(
                title: getTitle(item),
                svgIcon: getSvgIcon(item),
                onTap: () => _navigateToScreen(
                  parentContext,
                  item,
                ),
                width: width,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGridView(BuildContext parentContext) {
    Map<String, List<T>> filteredCategories = _getFilteredCategories();

    return ListView.builder(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: width * 0.04,
      ),
      itemCount: filteredCategories.length,
      itemBuilder: (_, categoryIndex) {
        String categoryName = filteredCategories.keys.elementAt(categoryIndex);
        List<T> items = filteredCategories[categoryName]!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(
                left: 0,
                bottom: width * 0.025,
                top: categoryIndex == 0 ? 0 : width * 0.05,
              ),
              child: Text(
                categoryName,
                style: parentContext.menuCategoryHeader,
              ),
            ),
            Wrap(
              spacing: width * 0.035,
              runSpacing: width * 0.025,
              children: items.map((item) {
                return _CommonMenuGridItem(
                  title: getTitle(item),
                  svgIcon: getSvgIcon(item),
                  onTap: () => _navigateToScreen(
                    parentContext,
                    item,
                  ),
                  width: width,
                );
              }).toList(),
            ),
            SizedBox(height: width * 0.06),
          ],
        );
      },
    );
  }
}
