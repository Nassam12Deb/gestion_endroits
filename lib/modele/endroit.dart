import 'package:uuid/uuid.dart';
import 'dart:io';

const uuid = Uuid();

class Endroit {
  final String id;
  final String nom;
  final File? image;

  Endroit({
    required this.nom,
    this.image,
  }) : id = uuid.v4();

  Endroit copyWith({
    String? nom,
    File? image,
  }) {
    return Endroit(
      nom: nom ?? this.nom,
      image: image ?? this.image,
    );
  }
}