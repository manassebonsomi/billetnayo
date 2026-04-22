/*import 'package:flutter/material.dart';

class _SearchExampleState extends State<SearchExample> {
  final List<String> _items = [
    'Pomme',
    'Banane',
    'Orange',
    'Mangue',
    'Ananas',
    'Fraise',
    'Kiwi'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recherche avec SearchAnchor")),
      body: Center(
        child: SearchAnchor(
          builder: (BuildContext context, SearchController controller) {
            return SearchBar(
              controller: controller,
              hintText: "Rechercher un fruit...",
              onChanged: (value) {
                controller.openView(); // Ouvre la vue de recherche
              },
              leading: const Icon(Icons.search),
            );
          },
          suggestionsBuilder:
              (BuildContext context, SearchController controller) {
            final query = controller.text.toLowerCase();
            final results = _items
                .where((item) => item.toLowerCase().contains(query))
                .toList();

            return results.map((suggestion) {
              return ListTile(
                title: Text(suggestion),
                onTap: () {
                  controller.closeView(
                      suggestion); // Ferme la recherche et remplit le champ
                },
              );
            });
          },
        ),
      ),
    );
  }
}
*/