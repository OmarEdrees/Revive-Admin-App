import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';
import 'package:revive_admin/features/requests/view_models/cubit/get_all_requests_cubit.dart';
import 'package:revive_admin/features/requests/views/widgets/request_card.dart';
import 'package:revive_admin/generated/locale_keys.g.dart';

class RequestGridView extends StatelessWidget {
  const RequestGridView(
      {super.key, required this.requests, required this.cubit});
  final List<RequestModel> requests;
  final GetAllRequestsCubit cubit;

  @override
  Widget build(BuildContext context) {
    return requests.isEmpty
        ? Center(
            child: Text(
              LocaleKeys.requests_NoRequests.tr(),
              style: AppTextStyles.title24PrimaryColorW500,
            ),
          )
        : GridView.builder(
            padding: EdgeInsets.symmetric(
              horizontal: context.width * 0.03,
              vertical: context.height * 0.01,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: context.width * 0.03,
              mainAxisSpacing: context.height * 0.007,
            ),
            itemCount: requests.length,
            itemBuilder: (context, index) {
              return RequestCard(
                requestModel: requests[index],
                cubit: cubit,
              );
            },
          );
  }
}
