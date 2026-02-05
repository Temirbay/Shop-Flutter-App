import 'package:hive_flutter/adapters.dart';
import 'package:json_annotation/json_annotation.dart';

part 'product_category.g.dart';

@HiveType(typeId: 2)
@JsonSerializable()
class ProductCategory {
  @HiveField(0)
  @JsonKey(name: 'id')
  final int id;

  @HiveField(1)
  @JsonKey(name: 'name')
  final String name;

  @HiveField(2)
  @JsonKey(name: 'slug')
  final String slug;

  @HiveField(3)
  @JsonKey(name: 'image')
  final String image;

  @HiveField(4)
  @JsonKey(
    name: 'creationAt',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime creationAt;

  @HiveField(5)
  @JsonKey(
    name: 'updatedAt',
    fromJson: _dateTimeFromJson,
    toJson: _dateTimeToJson,
  )
  final DateTime updatedAt;

  static String _dateTimeToJson(DateTime time) => time.toIso8601String();

  static DateTime _dateTimeFromJson(String time) => DateTime.parse(time);

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryFromJson(json);

  Map<String, dynamic> toJson() => _$ProductCategoryToJson(this);

  const ProductCategory(
    this.id,
    this.name,
    this.slug,
    this.image,
    this.creationAt,
    this.updatedAt,
  );
}
