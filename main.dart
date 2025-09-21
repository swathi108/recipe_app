import 'package:flutter/material.dart';

// Recipe model
class Recipe {
  final String id;
  final String title;
  final String category;
  final String imageAsset;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.imageAsset,
    required this.ingredients,
    required this.steps,
  });
}

// Sample data with assets
final Map<String, List<Recipe>> recipesByCategory = {
  'Breakfast': [
    Recipe(
      id: 'r1',
      title: 'Idly',
      category: 'Breakfast',
      imageAsset: 'assets/idly.jpg',
      ingredients: ['Rice', 'Urad Dal', 'Salt'],
      steps: ['Soak rice & dal', 'Grind', 'Ferment overnight', 'Steam and serve'],
    ),
    Recipe(
      id: 'r2',
      title: 'Dosa',
      category: 'Breakfast',
      imageAsset: 'assets/dosa.jpg',
      ingredients: ['Rice', 'Urad Dal', 'Oil'],
      steps: ['Prepare batter', 'Spread on pan', 'Cook until crispy'],
    ),
    Recipe(
      id: 'r3',
      title: 'Pongal',
      category: 'Breakfast',
      imageAsset: 'assets/pon.jpg',
      ingredients: ['Rice', 'Moong dal', 'Pepper', 'Cashew'],
      steps: ['Cook rice & dal', 'Add seasoning', 'Mix well'],
    ),
    Recipe(
      id: 'r4',
      title: 'Vada',
      category: 'Breakfast',
      imageAsset: 'assets/vada.jpg',
      ingredients: ['Urad Dal', 'Green chili', 'Salt'],
      steps: ['Soak dal', 'Grind to paste', 'Deep fry'],
    ),
    Recipe(
      id: 'r5',
      title: 'Combo Offers',
      category: 'Breakfast',
      imageAsset: 'assets/off.jpg',
      ingredients: ['Idly', 'Vada', 'Pongal', 'Chutney'],
      steps: ['Serve all items together with chutney & sambar'],
    ),
  ],
  'Desserts': [
    Recipe(
      id: 'r6',
      title: 'Chocolate Cake',
      category: 'Desserts',
      imageAsset: 'assets/cakepiece.jpg',
      ingredients: ['Flour', 'Cocoa', 'Eggs', 'Butter', 'Sugar'],
      steps: ['Mix ingredients', 'Bake at 180°C', 'Decorate and serve'],
    ),
  ],
 'Vegan': [
    Recipe(
      id: 'r7',
      title: 'Vegan Salad',
      category: 'Vegan',
      imageAsset: 'assets/sal.jpg',
      ingredients: ['Lettuce', 'Tomatoes', 'Cucumber', 'Olive oil'],
      steps: ['Chop vegetables', 'Mix in a bowl', 'Drizzle olive oil'],
    ), 
 ],
};

void main() {
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
              fontSize: 22, fontWeight: FontWeight.bold, color: Colors.brown),
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final categories = recipesByCategory.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('🍴 Recipe Categories'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 105, 23, 120),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => RecipeListScreen(category: category),
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [Colors.purple, const Color.fromARGB(255, 230, 67, 255)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  category,
                  style: Theme.of(context)
                      .textTheme
                      .headlineMedium
                      ?.copyWith(color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class RecipeListScreen extends StatelessWidget {
  final String category;
  const RecipeListScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final recipes = recipesByCategory[category] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text('$category Recipes'),
        backgroundColor: Colors.purpleAccent,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return Card(
            margin: const EdgeInsets.all(10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(recipe.imageAsset,
                    width: 60, height: 60, fit: BoxFit.cover),
              ),
              title: Text(recipe.title,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RecipeDetailScreen(recipe: recipe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
        backgroundColor: const Color.fromARGB(255, 67, 3, 78),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(recipe.imageAsset),
            ),
            const SizedBox(height: 16),
            Text('🥗 Ingredients',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            ...recipe.ingredients.map((ing) => Text('• $ing')).toList(),
            const SizedBox(height: 16),
            Text('👨‍🍳 Steps',
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            ...recipe.steps.asMap().entries.map((entry) {
              final stepNumber = entry.key + 1;
              final stepText = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text('$stepNumber. $stepText'),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
