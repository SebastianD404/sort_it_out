import 'package:flutter/material.dart';
import 'screens/game_demo.dart';
import 'models/level.dart';
import 'data/item_pools.dart';

void main() => runApp(const DemoApp());

class DemoApp extends StatelessWidget {
  const DemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SortIt Out - Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Nunito', scaffoldBackgroundColor: const Color(0xFFF5F4E8)),
      home: DemoGameScreen(
        level: Level(
          levelNumber: 1,
          locationName: 'House',
          spawnRate: Duration(milliseconds: 900),
          maxActiveItems: 12,
          targetItemsToSort: 10,
          maxContaminationPercent: 30,
          maxPileUps: 3,
          allowedWasteItems: ItemPools.houseItemsForLevel(1),
        ),
      ),
    );
  }
}
