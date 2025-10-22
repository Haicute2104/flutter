import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../entities/recipe.dart';
import '../../repositories/recipe_repository.dart';

class GetRecipeByIdUseCase {
  final RecipeRepository repository;

  GetRecipeByIdUseCase(this.repository);

  Future<Either<Failure, Recipe>> call(String id) async {
    return await repository.getRecipeById(id);
  }
}

