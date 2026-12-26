import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/di/injection_container.dart';
import '../bloc/profile_photo_cubit.dart';

/// Round profile picture: a newly [picked] file, else the saved photo at
/// [path], else a person icon.
class ProfilePhoto extends StatelessWidget {
  const ProfilePhoto({
    super.key,
    this.path,
    this.picked,
    this.radius = 44,
    this.emptyIcon = Icons.person,
    this.name,
  });

  final String? path;
  final String? picked;
  final double radius;
  final IconData emptyIcon;

  /// Without a photo, the first letters of this name stand for it.
  final String? name;

  String get _initials => (name ?? '')
      .trim()
      .split(RegExp(r'\s+'))
      .where((word) => word.isNotEmpty)
      .take(2)
      // By character, so that an Indian letter keeps its vowel sign.
      .map((word) => word.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return BlocProvider(
      // A new photo has a new path.
      key: ValueKey(path),
      create: (_) => sl<ProfilePhotoCubit>()..load(path),
      child: BlocBuilder<ProfilePhotoCubit, Uint8List?>(
        builder: (context, bytes) {
          final ImageProvider? image = picked != null
              ? FileImage(File(picked!))
              : (bytes == null || bytes.isEmpty ? null : MemoryImage(bytes));
          // The gold ring of the approved design.
          return CircleAvatar(
            radius: radius + 3,
            backgroundColor: colors.secondary,
            child: CircleAvatar(
              radius: radius,
              backgroundColor: Color.alphaBlend(
                colors.primary.withValues(alpha: 0.1),
                colors.surface,
              ),
              foregroundImage: image,
              child: image != null
                  ? null
                  : _initials.isEmpty
                  ? Icon(emptyIcon, size: radius * 0.8, color: colors.primary)
                  : Text(
                      _initials,
                      style: TextStyle(
                        fontSize: radius * 0.65,
                        fontWeight: FontWeight.w700,
                        color: colors.primary,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}
