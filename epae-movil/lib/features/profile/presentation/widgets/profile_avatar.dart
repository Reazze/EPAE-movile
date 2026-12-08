import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../providers/profile_photo_providers.dart';
import '../providers/profile_provider.dart';

enum _PhotoAction { camera, gallery, remove }

class ProfileAvatar extends ConsumerWidget {
  const ProfileAvatar({required this.initials, super.key});

  final String initials;

  static const double _radius = 48;

  Future<void> _showOptions(BuildContext context, WidgetRef ref) async {
    final hasPhoto = ref.read(profileProvider).valueOrNull?.hasPhoto ?? false;

    final action = await showModalBottomSheet<_PhotoAction>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Tomar foto'),
              onTap: () => Navigator.pop(ctx, _PhotoAction.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Elegir de la galería'),
              onTap: () => Navigator.pop(ctx, _PhotoAction.gallery),
            ),
            if (hasPhoto)
              ListTile(
                leading: const Icon(Icons.delete_outline),
                title: const Text('Quitar foto'),
                onTap: () => Navigator.pop(ctx, _PhotoAction.remove),
              ),
          ],
        ),
      ),
    );

    if (action == null || !context.mounted) return;

    switch (action) {
      case _PhotoAction.camera:
        await _pick(context, ref, ImageSource.camera);
      case _PhotoAction.gallery:
        await _pick(context, ref, ImageSource.gallery);
      case _PhotoAction.remove:
        await _remove(context, ref);
    }
  }

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref,
    ImageSource source,
  ) async {
    final messenger = ScaffoldMessenger.of(context);

    final XFile? picked;
    try {
      picked = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
        preferredCameraDevice: CameraDevice.front,
      );
    } catch (_) {
      messenger.showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo acceder a la cámara o galería. Revisa los permisos.',
          ),
        ),
      );
      return;
    }

    if (picked == null || !context.mounted) return;
    final path = picked.path;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Nueva foto de perfil'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.file(
                File(path),
                width: 180,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            const Text('¿Usar esta foto?'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final failure =
        await ref.read(profilePhotoControllerProvider.notifier).upload(path);
    messenger.showSnackBar(
      SnackBar(content: Text(failure?.message ?? 'Foto actualizada.')),
    );
  }

  Future<void> _remove(BuildContext context, WidgetRef ref) async {
    final messenger = ScaffoldMessenger.of(context);

    final failure =
        await ref.read(profilePhotoControllerProvider.notifier).remove();
    messenger.showSnackBar(
      SnackBar(content: Text(failure?.message ?? 'Foto eliminada.')),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final photo = ref.watch(profilePhotoProvider);
    final profile = ref.watch(profileProvider);
    final busy = ref.watch(profilePhotoControllerProvider).isLoading;
    final bytes = photo.valueOrNull;

    return Semantics(
      label: 'Foto de perfil',
      child: Stack(
        children: [
          CircleAvatar(
            radius: _radius,
            backgroundColor: scheme.primary,
            backgroundImage: bytes == null ? null : MemoryImage(bytes),
            onBackgroundImageError: bytes == null ? null : (_, __) {},
            child: bytes != null
                ? null
                : photo.isLoading
                    ? SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: scheme.onPrimary,
                        ),
                      )
                    : Text(
                        initials,
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: scheme.onPrimary,
                        ),
                      ),
          ),
          if (busy)
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black45,
                ),
                child: Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
          if (profile.hasValue && !busy)
            Positioned(
              right: 0,
              bottom: 0,
              child: Material(
                color: scheme.surface,
                elevation: 2,
                shape: CircleBorder(side: BorderSide(color: scheme.outline)),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => _showOptions(context, ref),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.photo_camera_outlined, size: 18),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}