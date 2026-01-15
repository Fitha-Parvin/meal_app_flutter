import 'package:http/http.dart' as http;
import '../models/meal_list_model.dart';
import '../models/meal_detail_model.dart';

class ApiService {
  static Future<List<Meal>> fetchChickenMeals() async {
    final response = await http.get(
      Uri.parse(
          "https://www.themealdb.com/api/json/v1/1/filter.php?c=Chicken"),
    );

    return mealListResponseFromJson(response.body).meals;
  }

  static Future<MealDetail> fetchMealDetail(String id) async {
    final response = await http.get(
      Uri.parse(
          "https://www.themealdb.com/api/json/v1/1/lookup.php?i=$id"),
    );

    return mealDetailResponseFromJson(response.body).meals.first;
  }
}
