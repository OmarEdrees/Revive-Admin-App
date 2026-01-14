import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:revive_admin/core/utilies/assets/lotties/app_lotties.dart';
import 'package:revive_admin/core/utilies/styles/app_text_styles.dart';
import 'package:revive_admin/features/requests/view_models/cubit/get_all_requests_cubit.dart';
import 'package:revive_admin/features/requests/views/widgets/requests_grid_view.dart';

class RequestsScreenBody extends StatelessWidget {
  const RequestsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetAllRequestsCubit, GetAllRequestsState>(
      builder: (context, state) {
        if (state is GetAllRequestsLoading) {
          return Center(
            child: Lottie.asset(AppLotties.recyclableProducts),
          );
        }

        if (state is GetAllRequestsFailed) {
          return Center(
            child: Text(
              state.errorMessage,
              style: AppTextStyles.title24PrimaryColorW500,
              textAlign: TextAlign.center,
            ),
          );
        }

        var cubit = context.read<GetAllRequestsCubit>();
        return TabBarView(
          children: [
            RequestGridView(requests: cubit.pendingRequests, cubit: cubit),
            RequestGridView(requests: cubit.acceptedRequests, cubit: cubit),
            RequestGridView(requests: cubit.rejectedRequests, cubit: cubit),
          ],
        );
      },
    );
  }
}
