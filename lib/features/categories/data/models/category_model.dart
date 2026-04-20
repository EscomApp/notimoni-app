import 'package:notimoni/features/categories/domain/entities/category.dart';

class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.type,
    required super.label,
    required super.iconUrl,
    super.userId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: (json['uuid'] ?? json['id']).toString(),
      label: (json['label'] ?? '').toString(),
      type: (json['type'] ?? '').toString(),
      iconUrl: (json['icon_url'] ?? json['iconUrl'] ?? '').toString(),
      userId: json['user_id']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'label': label,
    'icon_url': iconUrl,
    'type': type,
  };
}

