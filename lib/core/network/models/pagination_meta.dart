class PaginationMeta {
  final int currentPage;
  final int perPage;
  final int totalData;

  PaginationMeta({
    required this.currentPage,
    required this.perPage,
    required this.totalData,
  });

  factory PaginationMeta.fromJson(Map<String, dynamic> json) {
    return PaginationMeta(
      currentPage: json['current_page'] as int,
      perPage: json['per_page'] as int,
      totalData: json['total_data'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'per_page': perPage,
      'total_data': totalData,
    };
  }
}
