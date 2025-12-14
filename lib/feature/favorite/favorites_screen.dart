import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../home/truck_details_screen.dart';
import '../home/truck_provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<TruckProvider>().favorites;

    return Scaffold(
      appBar: AppBar(title: const Text("المفضلة" , style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)) ,
              backgroundColor: const Color(0xff1e4262),
),
      
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet"))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final truck = favorites[index];
                return ListTile(
                  leading: Image.asset(truck.imagePath, width: 50),
                  title: Text(truck.name),
                  subtitle: Text(truck.category),
                  trailing: const Icon(Icons.favorite, color: Colors.red),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TruckDetailsScreen(truck: truck),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
