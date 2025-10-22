import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/recipe.dart';
import '../../repositories/recipe_repository.dart';

class UpdateRecipeUseCase {
  final RecipeRepository repository;

  UpdateRecipeUseCase(this.repository);

  Future<Either<Failure, void>> call(Recipe recipe) async {
    return await repository.updateRecipe(recipe);
  }
}

