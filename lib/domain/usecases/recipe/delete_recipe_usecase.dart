import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../repositories/recipe_repository.dart';

class DeleteRecipeUseCase {
  final RecipeRepository repository;

  DeleteRecipeUseCase(this.repository);

  Future<Either<Failure, void>> call(String id) async {
    return await repository.deleteRecipe(id);
  }
}

