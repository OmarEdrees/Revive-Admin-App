part of 'get_all_requests_cubit.dart';

abstract class GetAllRequestsState {}

class GetAllRequestsInitial extends GetAllRequestsState {}

class GetAllRequestsLoading extends GetAllRequestsState {}

class GetAllRequestsSuccess extends GetAllRequestsState {}

class GetAllRequestsFailed extends GetAllRequestsState {
  final String errorMessage;
  GetAllRequestsFailed({required this.errorMessage});
}

class GetAllCompaniesFailed extends GetAllRequestsState {
  final String errorMessage;
  GetAllCompaniesFailed({required this.errorMessage});
}

// State جديد لتحديث الطلبات بعد تغيير الـ status
class GetAllRequestsUpdated extends GetAllRequestsState {}