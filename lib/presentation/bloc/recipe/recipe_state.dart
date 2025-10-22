import 'package:equatable/equatable.dart';
import '../../../domain/entities/recipe.dart';

abstract class RecipeState extends Equatable {
  const RecipeState();

  @override
  List<Object> get props => [];
}

class RecipeInitial extends RecipeState {}

class RecipeLoading extends RecipeState {}

class RecipesLoaded extends RecipeState {
  final List<Recipe> recipes;
  final List<Recipe> displayedRecipes;
  final String searchQuery;
  final String selectedCategory;

  const RecipesLoaded({
    required this.recipes,
    required this.displayedRecipes,
    this.searchQuery = '',
    this.selectedCategory = 'Tất cả',
  });

  @override
  List<Object> get props => [recipes, displayedRecipes, searchQuery, selectedCategory];

  RecipesLoaded copyWith({
    List<Recipe>? recipes,
    List<Recipe>? displayedRecipes,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return RecipesLoaded(
      recipes: recipes ?? this.recipes,
      displayedRecipes: displayedRecipes ?? this.displayedRecipes,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class RecipeDetailLoaded extends RecipeState {
  final Recipe recipe;

  const RecipeDetailLoaded(this.recipe);

  @override
  List<Object> get props => [recipe];
}

class RecipeOperationSuccess extends RecipeState {
  final String message;

  const RecipeOperationSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class RecipeError extends RecipeState {
  final String message;

  const RecipeError(this.message);

  @override
  List<Object> get props => [message];
}

