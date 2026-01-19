import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revive_admin/core/utilies/colors/app_colors.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:revive_admin/features/language_switch.dart';
import 'package:revive_admin/features/requests/view_models/cubit/get_all_requests_cubit.dart';
import 'package:revive_admin/features/requests/views/widgets/requests_screen_body.dart';
import 'package:revive_admin/generated/locale_keys.g.dart';

class RequestsScreen extends StatelessWidget {
  const RequestsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isEnglish = context.locale.languageCode == 'en';
    return BlocProvider(
      create: (context) => GetAllRequestsCubit(),
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            backgroundColor: AppColors.secondryColor,
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    LocaleKeys.Splash_changeLanguage.tr(),
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Switch(
                      activeColor: Colors.black,
                      value: isEnglish,
                      onChanged: (value) {
                        if (value) {
                          context.setLocale(const Locale('en'));
                        } else {
                          context.setLocale(const Locale('ar'));
                        }
                      },
                    ),
                  ),
                ],
              ),
            ],
            title: Text(
              LocaleKeys.requests_Requests.tr(),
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
                Tab(text: LocaleKeys.requests_Pending.tr()),
                Tab(text: LocaleKeys.requests_Accepted.tr()),
                Tab(text: LocaleKeys.requests_Reject.tr()),
              ],
            ),
          ),
          body: RequestsScreenBody(),
        ),
      ),
    );
  }
}
