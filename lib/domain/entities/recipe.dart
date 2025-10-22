import 'package:equatable/equatable.dart';

class Recipe extends Equatable {
  final String id;
  final String name;
  final String category;
  final int time;
  final String imageUrl;
  final String videoUrl;
  final String ingredients;
  final String steps;

  const Recipe({
    required this.id,
    required this.name,
    required this.category,
    required this.time,
    required this.imageUrl,
    required this.videoUrl,
    required this.ingredients,
    required this.steps,
  });

  @override
  List<Object> get props => [
        id,
        name,
        category,
        time,
        imageUrl,
        videoUrl,
        ingredients,
        steps,
      ];
}

