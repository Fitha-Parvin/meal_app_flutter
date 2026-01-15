import 'dart:convert';

MealListResponse mealListResponseFromJson(String str) =>
    MealListResponse.fromJson(json.decode(str));

class MealListResponse {
  List<Meal> meals;

  MealListResponse({required this.meals});

  factory MealListResponse.fromJson(Map<String, dynamic> json) =>
      MealListResponse(
        meals: List<Meal>.from(json["meals"].map((x) => Meal.fromJson(x))),
      );
}

class Meal {
  String strMeal;
  String strMealThumb;
  String idMeal;

  Meal({
    required this.strMeal,
    required this.strMealThumb,
    required this.idMeal,
  });

  factory Meal.fromJson(Map<String, dynamic> json) => Meal(
    strMeal: json["strMeal"],
    strMealThumb: json["strMealThumb"],
    idMeal: json["idMeal"],
  );
}
