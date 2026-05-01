class Metadata {
  final int currentPage;
  final int numberOfPages;
  final int limit;
  final int? nextpage;

  const Metadata({
    required this.currentPage,
    required this.numberOfPages,
    required this.limit,
    required this.nextpage,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) {
    return Metadata(
      currentPage: json['currentPage'] ?? 0,
      numberOfPages: json['numberOfPages'] ?? 0,
      limit: json['limit'] ?? 0,
      nextpage: json['nextpage'],
    );
  }
}
