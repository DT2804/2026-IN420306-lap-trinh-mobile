import 'package:flutter/material.dart';

class TravelTabs extends StatelessWidget {
  const TravelTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return const DefaultTabController(
      length: 3,
      child: Column(
        children: [
          TabBar(
            tabs: [
              Tab(icon: Icon(Icons.directions_car), text: 'Xe hơi'),
              Tab(icon: Icon(Icons.directions_transit), text: 'Tàu hỏa'),
              Tab(icon: Icon(Icons.directions_bike), text: 'Xe đạp'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                Center(child: Icon(Icons.directions_car, size: 160)),
                Center(child: Icon(Icons.directions_transit, size: 160)),
                Center(child: Icon(Icons.directions_bike, size: 160)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}