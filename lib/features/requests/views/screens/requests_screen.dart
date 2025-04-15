import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revive_admin/core/utilies/colors/app_colors.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:revive_admin/features/requests/view_models/cubit/get_all_requests_cubit.dart';
import 'package:revive_admin/features/requests/views/widgets/requests_screen_body.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetAllRequestsCubit(),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.secondryColor,
            title: Text(
              "Requests",
              style: AppTextStyles.title24WhiteW500,
            ),
            bottom: TabBar(
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              padding: EdgeInsets.symmetric(
                vertical: context.height * 0.007,
              ),
              indicatorSize: TabBarIndicatorSize.tab,
              labelStyle: AppTextStyles.title20PrimaryColorW500,
              unselectedLabelStyle: AppTextStyles.title18White,
              indicatorPadding: EdgeInsets.symmetric(
                horizontal: context.width * 0.02,
                vertical: context.height * 0.007,
              ),
              dividerHeight: 0,
              tabs: [
                Tab(text: "Pending"),
                Tab(text: "Accepted"),
                Tab(text: "Rejected"),
              ],
            ),
          ),
          body: RequestsScreenBody(),
        ),
      ),
    );
  }
}
