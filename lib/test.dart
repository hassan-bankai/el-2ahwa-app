import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/common/widgets/custom_app_bar.dart';
import 'package:qahwa/core/routing/app_routes.dart';
import 'package:qahwa/core/theme/app_color.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        leading: IconButton(
          onPressed: () =>
              Navigator.pushReplacementNamed(context, AppRoutes.loginRoute),
          icon: const Icon(
            LucideIcons.arrowLeft,
            color: AppColor.primaryTextColor,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    height: 100,
                    width: 100,
                  );
                },
              ),
            ),
            ElevatedButton(onPressed: () {}, child: Text('Next')),
          ],
        ),
      ),
    );
  }
}
