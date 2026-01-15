import 'package:flutter/material.dart';
import '../models/meal_detail_model.dart';
import '../services/api_service.dart';

class MealDetailScreen extends StatelessWidget {
  final String mealId;
  const MealDetailScreen({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meal Details")),
      body: FutureBuilder<MealDetail>(
        future: ApiService.fetchMealDetail(mealId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(meal.strMealThumb),
                ),
                const SizedBox(height: 12),
                Text(
                  meal.strMeal,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text("${meal.strCategory} • ${meal.strArea}",
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 16),
                const Text("Ingredients",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ...List.generate(meal.ingredients.length, (index) {
                  return Text(
                      "• ${meal.ingredients[index]} - ${meal.measures[index]}");
                }),
                const SizedBox(height: 16),
                const Text("Instructions",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(meal.strInstructions),
              ],
            ),
          );
        },
      ),
    );
  }
}
