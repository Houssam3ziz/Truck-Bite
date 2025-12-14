import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'truck_card.dart';
import 'truck_details_screen.dart';
import 'truck_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final truckProvider = Provider.of<TruckProvider>(context);
    final trucks = truckProvider.trucksList;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
    backgroundColor: const Color(0xff1e4262),
    title: const Material(
      color: Colors.transparent,
      child: Text(
        'TRUCKBITE',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
          color: Colors.white,
          letterSpacing: 1.2,)),
        ),
        actions: [

PopupMenuButton<String>(
  icon: Image.asset(
    'assets/images/logo-icon.png',
    width: 60,  // تعديل الحجم حسب الحاجة
    height: 60,
    fit: BoxFit.cover, // تعديل الحجم حسب الحاجة 
),
  onSelected: (value) => truckProvider.filterByCategory(value == "الجميع" ? null : value),
  itemBuilder: (context) => [
    const PopupMenuItem(value: "الجميع", child: Text("الجميع")),
    const PopupMenuItem(value: "اكل", child: Text("اكل")),
    const PopupMenuItem(value: "شاي", child: Text("شاي")),
    const PopupMenuItem(value: "حلى", child: Text("حلى")),
  ],
),




          PopupMenuButton<String>(

 icon: Image.asset(
    'assets/images/district-icon-svg-download-png-2428778.webp', 
    color: Colors.white,
    width: 50,  // تعديل الحجم حسب الحاجة
    height: 50, // تعديل الحجم حسب الحاجة
  ),
  onSelected: (value) => truckProvider.filterByDistrict(value == "الكل" ? null : value),
  itemBuilder: (context) => [
    const PopupMenuItem(value: "الكل", child: Text("الكل")),
    const PopupMenuItem(value: "البساتين", child: Text("البساتين")),
    const PopupMenuItem(value: "المرجان", child: Text("المرجان")),
    const PopupMenuItem(value: "المحمدية", child: Text("المحمدية")),
    const PopupMenuItem(value: "ابحر الشمالية", child: Text("ابحر الشمالية")),
  ],
),

        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trucks.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final truck = trucks[index];
          final isFav = truckProvider.isFavorite(truck);

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TruckDetailsScreen(truck: truck),
                ),
              );
            },
            child: Stack(
              children: [
                TruckCard(truck: truck),
                Positioned(
                  right: 8,
                  top: 8,
                  child: IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                    ),
                    onPressed: () => truckProvider.toggleFavorite(truck),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
