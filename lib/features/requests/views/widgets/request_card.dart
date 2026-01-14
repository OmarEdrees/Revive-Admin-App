import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revive_admin/core/app_route/route_names.dart';
import 'package:revive_admin/core/components/custom_drop_down_button_form_field.dart';
import 'package:revive_admin/core/components/custom_elevated_button.dart';
import 'package:revive_admin/core/helper/custom_dialog.dart'; // Assuming this is the updated dialog file
import 'package:revive_admin/core/helper/get_image_name.dart';
import 'package:revive_admin/core/utilies/colors/app_colors.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';
import 'package:revive_admin/features/requests/view_models/cubit/get_all_requests_cubit.dart';
import 'package:revive_admin/features/requests/views/widgets/quantity_and_product_name.dart';
import 'package:revive_admin/generated/locale_keys.g.dart';

class RequestCard extends StatelessWidget {
  const RequestCard({
    super.key,
    required this.requestModel,
    required this.cubit,
  });

  final RequestModel requestModel;
  final GetAllRequestsCubit cubit;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushScreen(RouteNames.requestDetailsScreen,
            arguments: requestModel.toJson());
      },
      onLongPress: () {
        customDialog(
          message: LocaleKeys.requests_SelectRequest.tr(),
          confirmText: LocaleKeys.requests_AssignTo.tr(),
          cancelText: LocaleKeys.requests_Reject.tr(),
          onConfirm: () {
            context.popScreen();
            showModalBottomSheet(
              context: context,
              builder: (context) => BlocProvider.value(
                value: cubit,
                child: BlocBuilder<GetAllRequestsCubit, GetAllRequestsState>(
                  builder: (context, state) {
                    return Container(
                      padding: EdgeInsets.only(
                        left: context.width * 0.05,
                        right: context.width * 0.05,
                        top: context.height * 0.03,
                        bottom: context.height * 0.02,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: AppColors.secondryColor, width: 2.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            LocaleKeys.requests_CompanyName.tr(),
                            style: AppTextStyles.title20PrimaryColorW500,
                          ),
                          SizedBox(
                            height: context.height * 0.01,
                          ),
                          CustomDropDownButtonFormField(
                            userRoles: cubit
                                .getCompaniesByName(requestModel.categoryName),
                            hintText: LocaleKeys.requests_SelectCompany.tr(),
                            controller: cubit.companyController,
                          ),
                          Spacer(),
                          if (cubit
                              .getCompaniesByName(requestModel.categoryName)
                              .isEmpty)
                            Center(
                              child: Text(
                                LocaleKeys.requests_NoCompanies.tr(),
                                style: AppTextStyles.title20PrimaryColorW500,
                              ),
                            ),
                          Spacer(
                            flex: 2,
                          ),
                          Center(
                            child: CustomElevatedButton(
                              width: context.width * 0.9,
                              height: context.height * 0.07,
                              name: LocaleKeys.requests_Send.tr(),
                              onPressed: () {
                                cubit.assignRequest(
                                    requestId: requestModel.id,
                                    voucher: requestModel.productPrice,
                                    userId: requestModel.userId);
                                context.popScreen();
                              },
                            ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
          onCancel: () {
            cubit.rejectRequest(requestId: requestModel.id);
            context.popScreen();
          },
        );
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: context.width * 0.02,
          vertical: context.height * 0.01,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.secondryColor, width: 2.5),
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                getImageName(categoryName: requestModel.categoryName),
              ),
            ),
            SizedBox(
              height: context.height * 0.007,
            ),
            QuantityAndProductName(
              productName: requestModel.productName,
              quantity: requestModel.productQuantity.toString(),
            ),
          ],
        ),
      ),
    );
  }
}
