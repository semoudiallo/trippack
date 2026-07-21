import 'package:flutter/material.dart';
import '../screens/checklist_screen.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  Widget _buildTripCard({
    required BuildContext context,
    required String titre,
    required IconData icone,
    required Color couleur,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChecklistScreen(theme: titre),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Icon(icone, color: couleur, size: 36),
              const SizedBox(width: 20),
              Text(
                titre,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TripPack'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 32),
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Text(
                'Choisis ton type de voyage',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            _buildTripCard(
              context: context,
              titre: 'Plage',
              icone: Icons.beach_access,
              couleur: Colors.blue,
            ),
            _buildTripCard(
              context: context,
              titre: 'Montagne',
              icone: Icons.terrain,
              couleur: Colors.green,
            ),
            _buildTripCard(
              context: context,
              titre: 'Professionnel',
              icone: Icons.work,
              couleur: Colors.blueGrey,
            ),
          ],
        ),
      ),
    );
  }
}