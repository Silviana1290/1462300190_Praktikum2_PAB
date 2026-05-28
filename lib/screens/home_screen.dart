import 'package:flutter/material.dart';

import '../models/health_data.dart';
import '../widgets/doctor_card.dart';

class HomeScreen extends StatelessWidget {
  final Function(int) onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.0,
        ),
        itemCount: HealthData.items.length,
        itemBuilder: (context, index) {
          final item = HealthData.items[index];

          return DoctorCard(
            item: item,
            onTap: () {
              onNavigate(1);
            },
          );
        },
      ),
    );
  }
}