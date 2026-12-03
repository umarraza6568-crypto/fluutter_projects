import '../../domain/entities.dart';

class ProductModel extends ProductEntities {

  ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.category,
    required super.image,
    required super.rating,
    required super.ratingCount,
  });

  factory ProductModel.fromJson(Map<String,dynamic>json)
  {
    final ratingData = json['rating'] as Map<String,dynamic>? ?? {};

    return ProductModel(
      id: (json['id'] as num).toInt()  ,
      title: json['title'] as String? ??'untitled',
      price: (json['price'] as num).toDouble(),
      description: json['description'] as String? ??"",
      category: json['category']as String? ??"other",
      image: json['image']as String? ??"",
      rating: (ratingData['rate'] as num?)?.toDouble()?? 0,
      ratingCount: (ratingData['count'] as num?)?.toInt()??0);
  }
}
