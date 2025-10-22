import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/recipe_model.dart';

abstract class RecipeRemoteDataSource {
  Future<List<RecipeModel>> getRecipes();
  Future<RecipeModel> getRecipeById(String id);
  Future<void> addRecipe(RecipeModel recipe);
  Future<void> updateRecipe(RecipeModel recipe);
  Future<void> deleteRecipe(String id);
}

class RecipeRemoteDataSourceImpl implements RecipeRemoteDataSource {
  final FirebaseFirestore firestore;
  static const String collectionName = 'recipes';

  RecipeRemoteDataSourceImpl({required this.firestore});

  @override
  Future<List<RecipeModel>> getRecipes() async {
    try {
      final snapshot = await firestore.collection(collectionName).get();
      return snapshot.docs
          .map((doc) => RecipeModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw Exception('Failed to get recipes: $e');
    }
  }

  @override
  Future<RecipeModel> getRecipeById(String id) async {
    try {
      final doc = await firestore.collection(collectionName).doc(id).get();
      if (!doc.exists) {
        throw Exception('Recipe not found');
      }
      return RecipeModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get recipe: $e');
    }
  }

  @override
  Future<void> addRecipe(RecipeModel recipe) async {
    try {
      final docRef = firestore.collection(collectionName).doc();
      final recipeWithId = RecipeModel(
        id: docRef.id,
        name: recipe.name,
        category: recipe.category,
        time: recipe.time,
        imageUrl: recipe.imageUrl,
        videoUrl: recipe.videoUrl,
        ingredients: recipe.ingredients,
        steps: recipe.steps,
      );
      await docRef.set(recipeWithId.toJson());
    } catch (e) {
      throw Exception('Failed to add recipe: $e');
    }
  }

  @override
  Future<void> updateRecipe(RecipeModel recipe) async {
    try {
      await firestore
          .collection(collectionName)
          .doc(recipe.id)
          .update(recipe.toJson());
    } catch (e) {
      throw Exception('Failed to update recipe: $e');
    }
  }

  @override
  Future<void> deleteRecipe(String id) async {
    try {
      await firestore.collection(collectionName).doc(id).delete();
    } catch (e) {
      throw Exception('Failed to delete recipe: $e');
    }
  }
}

