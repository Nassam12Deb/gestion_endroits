import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ImagePrise extends StatefulWidget {
  final void Function(File image) onphotoselectionne;

  const ImagePrise({
    super.key,
    required this.onphotoselectionne,
  });

  @override
  State<ImagePrise> createState() => _ImagePriseState();
}

class _ImagePriseState extends State<ImagePrise> {
  File? _photoselectionne;

  Future<void> _prendrePhoto() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photoprise = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 800,
      maxHeight: 600,
    );

    if (photoprise != null) {
      setState(() {
        _photoselectionne = File(photoprise.path);
      });
      widget.onphotoselectionne(_photoselectionne!);
    }
  }

  Future<void> _choisirDepuisGalerie() async {
    final ImagePicker picker = ImagePicker();
    final XFile? photoprise = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 800,
      maxHeight: 600,
    );

    if (photoprise != null) {
      setState(() {
        _photoselectionne = File(photoprise.path);
      });
      widget.onphotoselectionne(_photoselectionne!);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_photoselectionne == null) {
      return Column(
        children: [
          Container(
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue, width: 2),
              borderRadius: BorderRadius.circular(12),
              color: Colors.blue[50],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.image_not_supported,
                  size: 64,
                  color: Colors.blue[300],
                ),
                const SizedBox(height: 16),
                Text(
                  'Aucune photo sélectionnée',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: _prendrePhoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Prendre une photo'),
              ),
              ElevatedButton.icon(
                onPressed: _choisirDepuisGalerie,
                icon: const Icon(Icons.image),
                label: const Text('Galerie'),
              ),
            ],
          ),
        ],
      );
    } else {
      return Column(
        children: [
          GestureDetector(
            onTap: _prendrePhoto,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                _photoselectionne!,
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                onPressed: _prendrePhoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Nouvelle photo'),
              ),
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    _photoselectionne = null;
                  });
                },
                icon: const Icon(Icons.delete),
                label: const Text('Supprimer'),
              ),
            ],
          ),
        ],
      );
    }
  }
}