
import 'package:flutter/material.dart';
import '../models/meal_list_model.dart';
import '../services/api_service.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatelessWidget {
  const MealListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Chicken Meals")),
      body: FutureBuilder<List<Meal>>(
        future: ApiService.fetchChickenMeals(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final meals = snapshot.data!;

          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(
                    meal.strMealThumb,
                    width: 60,
                    fit: BoxFit.cover,
                  ),
                  title: Text(meal.strMeal),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            MealDetailScreen(mealId: meal.idMeal),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
