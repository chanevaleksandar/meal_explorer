import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/meal_card.dart';
import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final _api = MealApiService();
  final _fav = FavoritesService();

  bool _loading = true;
  List<Meal> _meals = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    setState(() => _loading = true);

    try {
      final ids = await _fav.getFavoriteIds();

      if (ids.isEmpty) {
        setState(() {
          _meals = [];
          _loading = false;
        });
        return;
      }


      final results = await Future.wait(
        ids.map((id) => _api.fetchMealDetails(id).timeout(const Duration(seconds: 10))),
      );

      if (!mounted) return;
      setState(() {
        _meals = results;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _loading = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Favorites error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite recipes'),
        backgroundColor: color.primary,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _meals.isEmpty
          ? const Center(
        child: Text(
          'No favorites yet.',
          textAlign: TextAlign.center,
        ),
      )
          : RefreshIndicator(
        onRefresh: _loadFavorites,
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.78,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemCount: _meals.length,
          itemBuilder: (context, index) {
            final meal = _meals[index];
            return MealCard(
              meal: meal,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        RecipeDetailScreen(mealId: meal.id),
                  ),
                ).then((_) => _loadFavorites());
              },
            );
          },
        ),
      ),
    );
  }
}
