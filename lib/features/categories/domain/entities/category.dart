import 'package:equatable/equatable.dart';

class Category extends Equatable {
  const Category({
    required this.id,
    required this.type,
    required this.label,
    required this.iconUrl,
    this.userId,
  });

  final String id;
  final String type;
  final String label;
  final String iconUrl;
  final String? userId; // null => global

  @override
  List<Object?> get props => [id, type, label, iconUrl, userId];
}

