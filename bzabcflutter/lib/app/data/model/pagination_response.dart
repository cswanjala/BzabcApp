class Pagination {
  Pagination({
    this.page,
    this.perPage,
    this.total,
    this.totalPages,
  });

  int? page;
  int? perPage;
  int? total;
  int? totalPages;

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    perPage = json['perPage'];
    total = json['total'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['page'] = page;
    data['perPage'] = perPage;
    data['total'] = total;
    data['totalPages'] = totalPages;
    return data;
  }
}
