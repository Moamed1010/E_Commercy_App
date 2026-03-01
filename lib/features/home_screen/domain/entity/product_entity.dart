import 'package:e_commercy/features/home_screen/domain/entity/rating_entity.dart';

class ProductEntity {
  final int? id;
  final String? title;
  final String? description;
  final String? image;
  final String? category;
  final double? price;
  final RatingEntity? rating; 

  ProductEntity({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.image,
    required this.price,
    required this.rating,
  });
}