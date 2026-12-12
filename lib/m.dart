
class MealModel {
  final String strMeal;
  final String strMealThumb;
  final String idMeal;
  final String? strArea;
  final String strCountry;

  MealModel({
    required this.strMeal,
    required this.strMealThumb,
    required this.idMeal,
     this.strArea,
    required this.strCountry,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      strMeal: json['strMeal'],
      strMealThumb: json['strMealThumb'],
      idMeal: json['idMeal'],
      strArea: json['strArea'],
      strCountry: json['strCountry'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'strMeal': strMeal,
      'strMealThumb': strMealThumb,
      'idMeal': idMeal,
      'strArea': strArea,
      'strCountry': strCountry,
    };
  }
}
