import 'package:flutter/material.dart';
import 'package:flutter_practical_demo/core/theme/app_text_styles.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool centerTitle;
  final VoidCallback? onBack;

  const AppAppBar({
    super.key,
    required this.title,
    this.actions,
    this.centerTitle = true,
    this.onBack,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title, style: AppTextStyles.appBartitle),
      centerTitle: centerTitle,
      backgroundColor: Colors.white,
      elevation: 0.5,
      iconTheme: const IconThemeData(
        color: Colors.black87,
      ),
      leading: onBack != null
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new),
              onPressed: onBack,
            )
          : null,
      actions: actions,
    );
  }
}
