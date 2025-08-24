class Promotion {
  final int? id;
  final String? title;
  final String? description;
  final String? image;
  final double? price;
  final int? discount; // persen

  Promotion({
    this.id,
    this.title,
    this.description,
    this.image,
    this.price,
    this.discount,
  });

  factory Promotion.fromJson(Map<String, dynamic> json) {
    return Promotion(
      id: json['id'] is String ? int.tryParse(json['id']) : json['id'],
      title: json['title'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      price: json['price'] is String
          ? double.tryParse(json['price'])
          : json['price']?.toDouble(),
      discount: json['discount'] is String
          ? int.tryParse(json['discount'])
          : json['discount'],
    );
  }
}