import 'package:flutter/material.dart';
import 'package:aas_paas/theme/app_theme.dart';

class SearchTab extends StatelessWidget {
  const SearchTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Search Tab',
        style: TextStyle(fontSize: 18, color: AppColors.darkGreen),
      ),
    );
  }
}
