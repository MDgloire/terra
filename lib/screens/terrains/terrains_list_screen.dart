import 'package:flutter/material.dart';
import 'terrains_details_screen.dart';

class TerrainsListScreen extends StatelessWidget {
  const TerrainsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terrains disponibles"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          terrainCard(
            context,
            "Terrain Résidentiel",
            "Brazzaville",
            "500 m²",
            "25 000 000 FCFA",
          ),
          terrainCard(
            context,
            "Terrain Commercial",
            "Pointe-Noire",
            "700 m²",
            "40 000 000 FCFA",
          ),
          terrainCard(
            context,
            "Terrain Agricole",
            "Dolisie",
            "1000 m²",
            "15 000 000 FCFA",
          ),
        ],
      ),
    );
  }

  Widget terrainCard(
      BuildContext context,
      String nom,
      String ville,
      String superficie,
      String prix,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.landscape,
              size: 80,
              color: Colors.green,
            ),

            const SizedBox(height: 10),

            Text(
              nom,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(ville),
            Text(superficie),

            const SizedBox(height: 10),

            Text(
              prix,
              style: const TextStyle(
                color: Colors.green,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                      const TerrainDetailsScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Voir les détails",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}