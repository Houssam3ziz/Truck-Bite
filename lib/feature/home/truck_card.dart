import 'package:flutter/material.dart';
// import 'package:svg_flutter/svg.dart';

import 'data_of_truck.dart';

class TruckCard extends StatelessWidget {
  final Truck truck;

  const TruckCard({super.key, required this.truck});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
        ),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        AspectRatio(
          aspectRatio: 10 / 6, 
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              truck.imagePath,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(height: 16),
        Text(
          truck.name,
          overflow: TextOverflow.ellipsis,
          // textAlign: TextAlign.right,
          style: TextStyle(
            color: const Color(0xFF231F20),
            fontSize: 16,
            fontFamily: 'Alexandria',
            fontWeight: FontWeight.w600,
            height: 1.60,
          ),
        ),
        SizedBox(height: 12),
        Text(
          truck.description,
overflow: TextOverflow.ellipsis,          style: TextStyle(
            color: const Color(0xFF6D6265),
            fontSize: 12,
            fontFamily: 'Alexandria',
            fontWeight: FontWeight.w400,
            height: 1.50,
          ),
        )
      ]),
    );

    // Container(
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(8),
    //     boxShadow: [
    //       BoxShadow(
    //         color: Colors.grey.withOpacity(0.3),
    //         spreadRadius: 2,
    //         blurRadius: 5,
    //         offset: const Offset(0, 3),
    //       ),
    //     ],
    //   ),
    //   padding: const EdgeInsets.all(16),
    //   child: Column(
    //     mainAxisAlignment: MainAxisAlignment.center,
    //     children: [
    //       Image.asset(truck.image, height: 100),
    //       const SizedBox(height: 10),
    //       Text(truck.name, style: const TextStyle(fontWeight: FontWeight.bold)),
    //       Text(truck.category, style: const TextStyle(color: Colors.grey)),
    //     ],
    //   ),
    // );
  }
}
