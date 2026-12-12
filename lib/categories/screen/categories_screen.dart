import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:restaurant/api_service.dart';
import 'package:restaurant/cat.dart';
import 'package:restaurant/m.dart';

class CategoriesScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final ApiService _apiService = ApiService();
  List<MealModel> categories = [];

  Future<void> fetch() async {
    final data = await _apiService.get(
      endPoint: 'filter.php?c=Chicken',
   
    );

    categories = (data['meals'] as List)
        .map((e) => MealModel.fromJson(e))
        .toList();
    setState(() {});
  }

  @override
  void initState() {
    fetch();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Text('Meal Categories'),
              Expanded(
                child: GridView.builder(
                  itemCount: categories.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 30,
                    childAspectRatio: 1,
                    mainAxisSpacing: 20,
                  ),
                  itemBuilder: (context, index) => Container(
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: NetworkImage(categories[index].strMealThumb),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
