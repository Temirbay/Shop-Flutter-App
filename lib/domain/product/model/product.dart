import 'package:hive_flutter/adapters.dart';
import 'package:json_annotation/json_annotation.dart';
import 'product_category.dart';

part 'product.g.dart';

@HiveType(typeId: 1)
@JsonSerializable()
class Product {

  @HiveField(0)
  @JsonKey(name: 'id')
  final int id;

  @HiveField(1)
  @JsonKey(name: 'title')
  final String? title;

  @HiveField(2)
  @JsonKey(name: 'slug')
  final String? slug;

  @HiveField(3)
  @JsonKey(name: 'price')
  final int? price;

  @HiveField(4)
  @JsonKey(name: 'description')
  final String? description;

  @HiveField(5)
  @JsonKey(name: 'categoryId')
  final int categoryId;

  @HiveField(6)
  @JsonKey(name: 'images')
  final List<String>? images;

  @HiveField(7)
  @JsonKey(
    name: 'creationAt',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime creationAt;

  @HiveField(8)
  @JsonKey(
    name: 'updatedAt',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime updatedAt;

  static String _dateTimeToJson(DateTime time) => time.toIso8601String();

  static DateTime _dateTimeFromJson(String time) => DateTime.parse(time);

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);

  Map<String, dynamic> toJson() => _$ProductToJson(this);

  const Product(
      this.id,
      this.title,
      this.slug,
      this.price,
      this.description,
      this.categoryId,
      this.images,
      this.creationAt,
      this.updatedAt,
      );
}
