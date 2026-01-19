import 'dart:math';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:revive_admin/core/utilies/colors/app_colors.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/features/request_details/views/widgets/request_details_screen_body.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    var request = RequestModel.fromJson(args);
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: AppColors.secondryColor,
        title: Text(request.categoryName.tr()),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.width * 0.05,
          vertical: context.height * 0.007,
        ),
        child: RequestDetailsScreenBody(request: request),
      ),
    );
  }
}
