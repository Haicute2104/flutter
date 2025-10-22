import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../entities/recipe.dart';

abstract class RecipeRepository {
  Future<Either<Failure, List<Recipe>>> getRecipes();

  Future<Either<Failure, Recipe>> getRecipeById(String id);

  Future<Either<Failure, void>> addRecipe(Recipe recipe);

  Future<Either<Failure, void>> updateRecipe(Recipe recipe);

  Future<Either<Failure, void>> deleteRecipe(String id);
}

