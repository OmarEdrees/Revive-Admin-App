import 'package:flutter/material.dart';
import 'package:revive_admin/core/helper/get_image_name.dart';
import 'package:revive_admin/core/utilies/extensions/app_extensions.dart';
import 'package:revive_admin/features/request_details/views/widgets/request_details_list_tile.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';

class RequestDetailsScreenBody extends StatelessWidget {
  const RequestDetailsScreenBody({
    super.key,
    required this.request,
  });

  final RequestModel request;

  @override
  Widget build(BuildContext context) {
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
            title: "Category Name",
            value: request.categoryName,
          ),
          RequestDetailsListTile(
            title: "Product Name",
            value: request.productName,
          ),
          RequestDetailsListTile(
            title: "Product Quantity",
            value: request.productQuantity.toString(),
          ),
          RequestDetailsListTile(
            title: "Product Price",
            value: request.productPrice.toString(),
          ),
          RequestDetailsListTile(
            title: "User Name",
            value: request.userName,
          ),
          RequestDetailsListTile(
            title: "Company Name",
            value: request.companyName ?? "Not Assign",
          ),
          RequestDetailsListTile(
            title: "Company Recive Request",
            value: request.isComplete? "Yes":"No",
          ),
        ],
      ),
    );
  }
}
