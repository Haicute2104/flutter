import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/recipe_categories.dart';
import '../../../domain/entities/recipe.dart';
import '../../../domain/usecases/recipe/add_recipe_usecase.dart';
import '../../../domain/usecases/recipe/delete_recipe_usecase.dart';
import '../../../domain/usecases/recipe/get_recipe_by_id_usecase.dart';
import '../../../domain/usecases/recipe/get_recipes_usecase.dart';
import '../../../domain/usecases/recipe/update_recipe_usecase.dart';
import 'recipe_event.dart';
import 'recipe_state.dart';

class RecipeBloc extends Bloc<RecipeEvent, RecipeState> {
  final GetRecipesUseCase getRecipesUseCase;
  final GetRecipeByIdUseCase getRecipeByIdUseCase;
  final AddRecipeUseCase addRecipeUseCase;
  final UpdateRecipeUseCase updateRecipeUseCase;
  final DeleteRecipeUseCase deleteRecipeUseCase;

  RecipeBloc({
    required this.getRecipesUseCase,
    required this.getRecipeByIdUseCase,
    required this.addRecipeUseCase,
    required this.updateRecipeUseCase,
    required this.deleteRecipeUseCase,
  }) : super(RecipeInitial()) {
    on<LoadRecipesEvent>(_onLoadRecipes);
    on<LoadRecipeByIdEvent>(_onLoadRecipeById);
    on<AddRecipeEvent>(_onAddRecipe);
    on<UpdateRecipeEvent>(_onUpdateRecipe);
    on<DeleteRecipeEvent>(_onDeleteRecipe);
    on<SearchRecipesEvent>(_onSearchRecipes);
    on<FilterRecipesByCategoryEvent>(_onFilterRecipesByCategory);
  }

  Future<void> _onLoadRecipes(
      LoadRecipesEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await getRecipesUseCase();
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (recipes) {
        final sortedRecipes = _sortRecipesByTime(recipes);
        emit(RecipesLoaded(
          recipes: sortedRecipes,
          displayedRecipes: sortedRecipes,
        ));
      },
    );
  }

  Future<void> _onLoadRecipeById(
      LoadRecipeByIdEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await getRecipeByIdUseCase(event.id);
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (recipe) => emit(RecipeDetailLoaded(recipe)),
    );
  }

  Future<void> _onAddRecipe(
      AddRecipeEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await addRecipeUseCase(event.recipe);
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (_) => emit(const RecipeOperationSuccess('Thêm món ăn thành công')),
    );
  }

  Future<void> _onUpdateRecipe(
      UpdateRecipeEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await updateRecipeUseCase(event.recipe);
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (_) => emit(const RecipeOperationSuccess('Cập nhật món ăn thành công')),
    );
  }

  Future<void> _onDeleteRecipe(
      DeleteRecipeEvent event, Emitter<RecipeState> emit) async {
    emit(RecipeLoading());
    final result = await deleteRecipeUseCase(event.id);
    result.fold(
      (failure) => emit(RecipeError(failure.message)),
      (_) => emit(const RecipeOperationSuccess('Xóa món ăn thành công')),
    );
  }

  void _onSearchRecipes(SearchRecipesEvent event, Emitter<RecipeState> emit) {
    if (state is RecipesLoaded) {
      final currentState = state as RecipesLoaded;
      final filteredRecipes = _applyFilters(
        currentState.recipes,
        event.query,
        currentState.selectedCategory,
      );
      emit(currentState.copyWith(
        displayedRecipes: filteredRecipes,
        searchQuery: event.query,
      ));
    }
  }

  void _onFilterRecipesByCategory(
      FilterRecipesByCategoryEvent event, Emitter<RecipeState> emit) {
    if (state is RecipesLoaded) {
      final currentState = state as RecipesLoaded;
      final filteredRecipes = _applyFilters(
        currentState.recipes,
        currentState.searchQuery,
        event.category,
      );
      emit(currentState.copyWith(
        displayedRecipes: filteredRecipes,
        selectedCategory: event.category,
      ));
    }
  }

  List<Recipe> _applyFilters(
      List<Recipe> recipes, String searchQuery, String category) {
    var filtered = recipes;

    // Filter by category
    if (category != RecipeCategories.all) {
      filtered = filtered.where((recipe) => recipe.category == category).toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      filtered = filtered
          .where((recipe) =>
              recipe.name.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }

    // Sort by time
    return _sortRecipesByTime(filtered);
  }

  List<Recipe> _sortRecipesByTime(List<Recipe> recipes) {
    final sortedList = List<Recipe>.from(recipes);
    sortedList.sort((a, b) => a.time.compareTo(b.time));
    return sortedList;
  }
}

