class Review {
  final String id;
  final String productId;
  final String clientId;
  final String clientName;
  final double rating; // 1-5
  final String comment;
  final List<String>? images;
  final DateTime createdAt;
  final bool isVerifiedPurchase;

  Review({
    required this.id,
    required this.productId,
    required this.clientId,
    required this.clientName,
    required this.rating,
    required this.comment,
    this.images,
    required this.createdAt,
    this.isVerifiedPurchase = false,
  });
}