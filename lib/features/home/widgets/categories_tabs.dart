import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/localization/app_strings.dart';
import '../../../core/widgets/underline_tabs.dart';
import '../controller/home_controller.dart';
import '../model/news_category.dart';

class CategoriesTabs extends StatelessWidget {
  const CategoriesTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, child) {
        const categories = NewsCategory.values;
        return UnderlineTabs(
          labels: [for (final c in categories) context.tr(c.label)],
          selectedIndex: categories.indexOf(controller.selectedCategory),
          onTap: (index) => controller.changeCategory(categories[index]),
        );
      },
    );
  }
}
