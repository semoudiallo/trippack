import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/trip_items.dart';

class ChecklistScreen extends StatefulWidget {
  final String theme;

  const ChecklistScreen({super.key, required this.theme});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  late List<String> items;
  late List<bool> checkedItems;

  String get itemsKey => "checklist_items_${widget.theme}";
  String get checkedKey => "checklist_checked_${widget.theme}";

  @override
  void initState() {
    super.initState();
    items = tripItems[widget.theme] ?? [];
    checkedItems = List<bool>.filled(items.length, false, growable: true);
    _chargerDonnees();
  }

  Future<void> _chargerDonnees() async {
    final prefs = await SharedPreferences.getInstance();
    final savedItems = prefs.getStringList(itemsKey);
    final savedChecked = prefs.getStringList(checkedKey);

    if (savedItems != null && savedChecked != null) {
      setState(() {
        items = savedItems;
        checkedItems = savedChecked.map((v) => v == "true").toList();
      });
    }
  }

  Future<void> _sauvegarderDonnees() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(itemsKey, items);
    await prefs.setStringList(
      checkedKey,
      checkedItems.map((v) => v.toString()).toList(),
    );
  }

  double get progress {
    if (items.isEmpty) return 0;
    int checkedCount = checkedItems.where((c) => c).length;
    return checkedCount / items.length;
  }

  void _ajouterObjet() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Ajouter un objet"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Nom de l'objet",
            ),
            autofocus: true,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Annuler"),
            ),
            TextButton(
              onPressed: () {
                String nouvelObjet = controller.text.trim();
                if (nouvelObjet.isNotEmpty) {
                  setState(() {
                    items.add(nouvelObjet);
                    checkedItems.add(false);
                  });
                  _sauvegarderDonnees();
                }
                Navigator.pop(context);
              },
              child: const Text("Ajouter"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.theme),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                ),
                const SizedBox(height: 8),
                Text("${(progress * 100).round()} % complété"),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(items[index]),
                  value: checkedItems[index],
                  onChanged: (bool? newValue) {
                    setState(() {
                      checkedItems[index] = newValue ?? false;
                    });
                    _sauvegarderDonnees();
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _ajouterObjet,
        tooltip: 'Ajouter un objet',
        child: const Icon(Icons.add),
      ),
    );
  }
}