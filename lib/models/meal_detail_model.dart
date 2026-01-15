import 'dart:convert';

MealDetailResponse mealDetailResponseFromJson(String str) =>
    MealDetailResponse.fromJson(json.decode(str));

class MealDetailResponse {
  List<MealDetail> meals;

  MealDetailResponse({required this.meals});

  factory MealDetailResponse.fromJson(Map<String, dynamic> json) =>
      MealDetailResponse(
        meals: List<MealDetail>.from(
            json["meals"].map((x) => MealDetail.fromJson(x))),
      );
}

class MealDetail {
  String strMeal;
  String strMealThumb;
  String strInstructions;
  String strCategory;
  String strArea;
  List<String> ingredients;
  List<String> measures;

  MealDetail({
    required this.strMeal,
    required this.strMealThumb,
    required this.strInstructions,
    required this.strCategory,
    required this.strArea,
    required this.ingredients,
    required this.measures,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    List<String> ingredients = [];
    List<String> measures = [];

    for (int i = 1; i <= 20; i++) {
      final ing = json["strIngredient$i"];
      final mea = json["strMeasure$i"];

      if (ing != null && ing.toString().isNotEmpty) {
        ingredients.add(ing);
        measures.add(mea ?? "");
      }
    }

    return MealDetail(
      strMeal: json["strMeal"],
      strMealThumb: json["strMealThumb"],
      strInstructions: json["strInstructions"],
      strCategory: json["strCategory"],
      strArea: json["strArea"],
      ingredients: ingredients,
      measures: measures,
    );
  }
}
