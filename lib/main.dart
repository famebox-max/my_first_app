import 'package:flutter/material.dart';

void main() => runApp(const CardApp());

class CardApp extends StatelessWidget {
  const CardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
                home: const FarmScreen(),
    );
  }
}


class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.name,
    required this.role,
    required this.phone,
  });

  final String name;
  final String role;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const CircleAvatar(radius: 32, child: Icon(Icons.person, size: 32)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: textTheme.titleLarge),
                  Text(role),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.phone, size: 16),
                      const SizedBox(width: 4),
                      Text(phone),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Farmer {
  const Farmer(this.name, this.village);

  final String name;
  final String village;
}

class FarmerList extends StatelessWidget {
  const FarmerList({super.key});

  @override
  Widget build(BuildContext context) {
    const farmers = [
      Farmer('Amina Ngo', 'bangolan'),
      Farmer('Paul Essomba', 'bangurail'),
      Farmer('Grace Tabi', 'foumban'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('Farmers')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: farmers.length,
        itemBuilder: (context, index) {
          final f = farmers[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(f.name),
              subtitle: Text(f.village),
            ),
          );
        },
      ),
    );
  }
}

class OverflowTest extends StatelessWidget {
  const OverflowTest({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Overflow test')),
      body: const Row(
        children: [
            Expanded(
              child: Text(
                'A very very very very very very very very long title for one line',
                overflow: TextOverflow.ellipsis,
              ),
            ),
          Icon(Icons.star),
        ],
      ),
    );
  }
}

class Crop {
  const Crop(this.name, this.field, this.status);

  final String name;
  final String field;
  final String status;
}

class FarmScreen extends StatelessWidget {
  const FarmScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const crops = [
      Crop('Cassava', 'Field A, Mbalmayo', 'Growing'),
      Crop('Maize', 'Field B, Obala', 'Ready to harvest'),
      Crop('Cocoa', 'Field C, Bafia', 'Planted'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('My Farm')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: crops.length,
        itemBuilder: (context, index) {
          final c = crops[index];
          return Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.grass)),
              title: Text(c.name),
              subtitle: Text(c.field),
              trailing: Text(c.status),
            ),
          );
        },
      ),
    );
  }
}
