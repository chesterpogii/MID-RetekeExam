import 'package:flutter/material.dart';

class RecipePage extends StatelessWidget {
  const RecipePage({super.key});

  final List<Map<String, String>> recipes = const [
    {
      "name": "Espresso Martini",
      "image": "assets/images/",
      "recipe": "1. Grind beans finely.\n2. Brew in espresso machine.\n3. Serve hot."
    },
    {
      "name": "Cappuccino Cincao",
      "image": "assets/images/",
      "recipe": "1. Brew espresso.\n2. Steam milk.\n3. Add milk foam on top."
    },
    {
      "name": "Matcha Latte",
      "image": "assets/images/",
      "recipe": "1. Make espresso.\n2. Add steamed milk.\n3. Top with light foam."
    },
    {
      "name": "Mocha Mousse",
      "image": "assets/images/",
      "recipe": "1. Brew espresso.\n2. Add chocolate syrup.\n3. Mix with steamed milk & whipped cream."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Coffee Recipes")),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(12),
            child: ExpansionTile(
              leading: Image.asset(recipes[index]["image"]!, width: 50),
              title: Text(recipes[index]["name"]!),
              children: [
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Text(recipes[index]["recipe"]!),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
