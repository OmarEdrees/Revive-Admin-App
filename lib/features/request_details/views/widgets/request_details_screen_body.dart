import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:revive_admin/core/helper/get_image_name.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/features/request_details/views/widgets/request_details_list_tile.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';
import 'package:revive_admin/generated/locale_keys.g.dart';

class RequestDetailsScreenBody extends StatelessWidget {
  const RequestDetailsScreenBody({
    super.key,
    required this.request,
  });

  final RequestModel request;

  @override
  Widget build(BuildContext context) {
    print("222222222222222222222222222222222222${request.categoryName}");
    return SingleChildScrollView(
      child: Column(
        children: [
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                height: context.height * 0.3,
                fit: BoxFit.cover,
                getImageName(categoryName: request.categoryName),
              ),
            ),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_CategoryName.tr(),
            value: request.categoryName.tr(),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_ProductName.tr(),
            value: request.productName.tr(),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_ProductQuantity.tr(),
            value: request.productQuantity.toString(),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_ProductPrice.tr(),
            value: request.productPrice.toString(),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_UserName.tr(),
            value: request.userName,
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_CompanyName.tr(),
            value: request.companyName ??
                LocaleKeys.request_details_NotAssign.tr(),
          ),
          RequestDetailsListTile(
            title: LocaleKeys.request_details_CompanyRecive.tr(),
            value: request.isComplete
                ? LocaleKeys.request_details_Yes.tr()
                : LocaleKeys.request_details_No.tr(),
          ),
        ],
      ),
    );
  }
}
