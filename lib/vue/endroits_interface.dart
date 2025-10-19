import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/endroits_utilisateurs.dart';
import '../widgets/endroits_list.dart';
import 'ajout_endroit.dart';

class EndroitsInterface extends ConsumerWidget {
  const EndroitsInterface({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final endroitsutilisateur = ref.watch(endroitsprovider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes endroits préférés'),
        backgroundColor: Colors.blue,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, size: 28),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const AjoutEndroit(),
                ),
              );
            },
          ),
        ],
      ),
      body: EndroitsList(endroits: endroitsutilisateur),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AjoutEndroit(),
            ),
          );
        },
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}