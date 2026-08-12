class MarketItemModel {
  final String id;
  final String name;
  final String meta;
  final String price;
  final String rating;
  final int reviews;
  final String badgeText;
  final bool isNew;

  MarketItemModel({
    required this.id,
    required this.name,
    required this.meta,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.badgeText,
    this.isNew = false,
  });
}
