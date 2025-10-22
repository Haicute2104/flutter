import 'package:equatable/equatable.dart';
import '../../../domain/entities/recipe.dart';

abstract class RecipeEvent extends Equatable {
  const RecipeEvent();

  @override
  List<Object> get props => [];
}

class LoadRecipesEvent extends RecipeEvent {}

class LoadRecipeByIdEvent extends RecipeEvent {
  final String id;

  const LoadRecipeByIdEvent(this.id);

  @override
  List<Object> get props => [id];
}

class AddRecipeEvent extends RecipeEvent {
  final Recipe recipe;

  const AddRecipeEvent(this.recipe);

  @override
  List<Object> get props => [recipe];
}

class UpdateRecipeEvent extends RecipeEvent {
  final Recipe recipe;

  const UpdateRecipeEvent(this.recipe);

  @override
  List<Object> get props => [recipe];
}

class DeleteRecipeEvent extends RecipeEvent {
  final String id;

  const DeleteRecipeEvent(this.id);

  @override
  List<Object> get props => [id];
}

class SearchRecipesEvent extends RecipeEvent {
  final String query;

  const SearchRecipesEvent(this.query);

  @override
  List<Object> get props => [query];
}

class FilterRecipesByCategoryEvent extends RecipeEvent {
  final String category;

  const FilterRecipesByCategoryEvent(this.category);

  @override
  List<Object> get props => [category];
}

