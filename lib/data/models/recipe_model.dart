import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.name,
    required super.category,
    required super.time,
    required super.imageUrl,
    required super.videoUrl,
    required super.ingredients,
    required super.steps,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      category: json['category'] as String? ?? '',
      time: json['time'] as int? ?? 0,
      imageUrl: json['imageUrl'] as String? ?? '',
      videoUrl: json['videoUrl'] as String? ?? '',
      ingredients: json['ingredients'] as String? ?? '',
      steps: json['steps'] as String? ?? '',
    );
  }

  factory RecipeModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return RecipeModel(
      id: doc.id,
      name: data['name'] as String? ?? '',
      category: data['category'] as String? ?? '',
      time: data['time'] as int? ?? 0,
      imageUrl: data['imageUrl'] as String? ?? '',
      videoUrl: data['videoUrl'] as String? ?? '',
      ingredients: data['ingredients'] as String? ?? '',
      steps: data['steps'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'time': time,
      'imageUrl': imageUrl,
      'videoUrl': videoUrl,
      'ingredients': ingredients,
      'steps': steps,
    };
  }

  factory RecipeModel.fromEntity(Recipe recipe) {
    return RecipeModel(
      id: recipe.id,
      name: recipe.name,
      category: recipe.category,
      time: recipe.time,
      imageUrl: recipe.imageUrl,
      videoUrl: recipe.videoUrl,
      ingredients: recipe.ingredients,
      steps: recipe.steps,
    );
  }
}

