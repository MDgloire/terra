import 'package:flutter/material.dart';
import '../terrains/terrains_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mes favoris"),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [

          favoriteCard(context,
              "Terrain résidentiel",
              "Brazzaville - Bacongo",
              "25 000 000 FCFA"),

          favoriteCard(context,
              "Terrain agricole",
              "Pointe-Noire - Loandjili",
              "15 000 000 FCFA"),

        ],
      ),
    );
  }

  Widget favoriteCard(
      BuildContext context,
      String titre,
      String lieu,
      String prix,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: const CircleAvatar(
          backgroundColor: Colors.green,
          child: Icon(
            Icons.landscape,
            color: Colors.white,
          ),
        ),
        title: Text(titre),
        subtitle: Text("$lieu\n$prix"),
        isThreeLine: true,
        trailing: const Icon(
          Icons.favorite,
          color: Colors.red,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const TerrainDetailsScreen(),
            ),
          );
        },
      ),
    );
  }
}