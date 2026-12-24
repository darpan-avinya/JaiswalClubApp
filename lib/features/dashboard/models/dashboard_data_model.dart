import 'package:equatable/equatable.dart';

/// Dashboard summary metrics returned by the backend.
class DashboardDataModel extends Equatable {
  const DashboardDataModel({
    required this.totalMembers,
    required this.activePrograms,
    required this.pendingRequests,
  });

  final int totalMembers;
  final int activePrograms;
  final int pendingRequests;

  factory DashboardDataModel.fromJson(Map<String, dynamic> json) {
    return DashboardDataModel(
      totalMembers: (json['total_members'] as num?)?.toInt() ?? 0,
      activePrograms: (json['active_programs'] as num?)?.toInt() ?? 0,
      pendingRequests: (json['pending_requests'] as num?)?.toInt() ?? 0,
    );
  }

  @override
  List<Object?> get props => [totalMembers, activePrograms, pendingRequests];
}
