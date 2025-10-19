import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../modele/endroit.dart';

class EndroitsUtilisateur extends StateNotifier<List<Endroit>> {
  EndroitsUtilisateur() : super(const []);

  void ajoutendroit(String nom, {dynamic image}) {
    final nouvelEndroit = Endroit(
      nom: nom,
      image: image,
    );
    state = [nouvelEndroit, ...state];
  }

  void supprimerEndroit(String id) {
    state = state.where((endroit) => endroit.id != id).toList();
  }
}

final endroitsprovider = StateNotifierProvider<EndroitsUtilisateur, List<Endroit>>(
  (ref) => EndroitsUtilisateur(),
);