import 'dart:async';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revive_admin/core/di/dependancy_injection.dart';
import 'package:revive_admin/core/network/supabase/database/get_stream_data.dart';
import 'package:revive_admin/features/requests/models/company_model.dart';
import 'package:revive_admin/features/requests/models/request_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'get_all_requests_state.dart';

class GetAllRequestsCubit extends Cubit<GetAllRequestsState> {
  GetAllRequestsCubit() : super(GetAllRequestsInitial()) {
    getAllCompaines();
    getAllRequests();
  }

  StreamSubscription? getAllRequestsSubscription;
  StreamSubscription? getAllCompaniesSubscription;

  List<RequestModel> requests = [];
  List<RequestModel> pendingRequests = [];
  List<RequestModel> acceptedRequests = [];
  List<RequestModel> rejectedRequests = [];

  List<CompanyModel> companies = [];

  final companyController = TextEditingController();

  int retryCount = 0;
  final int maxRetries = 3;

  int companyRetryCount = 0;
  final int companyMaxRetries = 3;

  void getAllRequests() {
    emit(GetAllRequestsLoading());
    getAllRequestsSubscription?.cancel();

    getAllRequestsSubscription =
        streamData(tableName: "recycle_request").listen(
      (data) {
        try {
          if (data.isNotEmpty) {
            var newRequests =
                data.map((e) => RequestModel.fromJson(e)).toList();
            pendingRequests =
                newRequests.where((e) => e.status == "Pending").toList();
            acceptedRequests =
                newRequests.where((e) => e.status == "Accepted").toList();
            rejectedRequests =
                newRequests.where((e) => e.status == "Rejected").toList();
            log("Pending: ${pendingRequests.toString()}, Accepted: ${acceptedRequests.toString()}, Rejected: ${rejectedRequests.toString()}");
            emit(GetAllRequestsSuccess());
          } else {
            emit(GetAllRequestsFailed(errorMessage: "No requests found"));
          }
        } catch (e) {
          emit(GetAllRequestsFailed(errorMessage: e.toString()));
        }
      },
      onError: (error) async {
        if (retryCount < maxRetries) {
          emit(GetAllRequestsLoading());
          await Future.delayed(Duration(seconds: 2));
          getAllRequestsSubscription?.cancel();
          retryCount++;
          getAllRequests();
        } else {
          emit(GetAllRequestsFailed(
              errorMessage: "Max retries reached. ${error.toString()}"));
        }
      },
    );
  }

  void getAllCompaines() {
    getAllCompaniesSubscription = streamData(tableName: "companiess").listen(
      (data) async {
        try {
          if (data.isNotEmpty) {
            companies = data.map((e) => CompanyModel.fromJson(e)).toList();
            log("All companies: ${companies.toString()}");
          }
        } catch (e) {
          emit(GetAllCompaniesFailed(errorMessage: e.toString()));
        }
      },
      onError: (error) async {
        if (companyRetryCount < companyMaxRetries) {
          emit(GetAllRequestsLoading());
          await Future.delayed(Duration(seconds: 2));
          getAllCompaniesSubscription?.cancel();
          companyRetryCount++;
          getAllCompaines();
        } else {
          emit(GetAllCompaniesFailed(
              errorMessage: "Max retries reached. ${error.toString()}"));
        }
      },
    );
  }

  List<String> getCompaniesByName(String name) {
    return companies
        .where((element) =>
            element.industry.toLowerCase().contains(name.toLowerCase()))
        .map((company) => company.name)
        .toList();
  }

  String getCompanyId(String name) {
    var company = companies.firstWhere(
        (element) => element.name.toLowerCase().contains(name.toLowerCase()));
    return company.id;
  }

  String getCompanyName(String name) {
    var company = companies.firstWhere(
        (element) => element.name.toLowerCase().contains(name.toLowerCase()));
    return company.name;
  }

  Future<void> assignRequest(
      {required String requestId,
      required String userId,
      required double voucher}) async {
    try {
      log("Assigning request $requestId to company ${companyController.text}");
      emit(GetAllRequestsLoading());
      await getIt<SupabaseClient>().from("recycle_request").update({
        "company_id": getCompanyId(companyController.text),
        "company_name": getCompanyName(companyController.text),
        "status": "Accepted"
      }).eq("id", requestId);
      await getIt<SupabaseClient>().from("vouchers").upsert(
          {"voucher": voucher, "user_id": userId}).eq("user_id", requestId);
      getAllRequests();
      emit(GetAllRequestsUpdated());
    } catch (e) {
      emit(GetAllRequestsFailed(errorMessage: e.toString()));
    }
  }

  Future<void> rejectRequest({required String requestId}) async {
    try {
      log("Rejecting request $requestId");
      await getIt<SupabaseClient>().from("recycle_request").update({
        "status": "Rejected",
      }).eq("id", requestId);
      emit(GetAllRequestsLoading());
      await Future.delayed(Duration(milliseconds: 500));
      getAllRequests();
      emit(GetAllRequestsUpdated());
    } catch (e) {
      emit(GetAllRequestsFailed(errorMessage: e.toString()));
    }
  }

  @override
  Future<void> close() {
    getAllRequestsSubscription?.cancel();
    getAllCompaniesSubscription?.cancel();
    companyController.dispose();
    return super.close();
  }
}
