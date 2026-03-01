import 'package:e_commercy/features/home_screen/domain/entity/rating_entity.dart';

class RatingModel extends RatingEntity {
  RatingModel({required super.rate, required super.count});

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      rate: (json['rate'] as num?)?.toDouble(),
      count: json['count'],
    );
  }

  Map<String, dynamic> toJson() => {'rate': rate, 'count': count};
}
