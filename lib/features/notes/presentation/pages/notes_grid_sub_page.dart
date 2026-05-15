import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_item.dart';
import '../cubit/note_item_cubit.dart';
import '../states/note_item_state.dart';
import 'note_form_page.dart';

const List<Color> _noteColors = [
  Color(0xFFFFFFFF),
  Color(0xFFFFF9C4),
  Color(0xFFE8F5E9),
  Color(0xFFE3F2FD),
  Color(0xFFFCE4EC),
  Color(0xFFF3E5F5),
  Color(0xFFE0F7FA),
  Color(0xFFFFF3E0),
];

class NotesGridSubPage extends StatelessWidget {
  const NotesGridSubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteItemCubit, NoteItemState>(
      builder: (context, state) {
        if (state is NoteItemLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is NoteItemError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: AppColors.error),
                const SizedBox(height: AppSpacing.sm),
                Text(state.message, textAlign: TextAlign.center),
              ],
            ),
          );
        }
        if (state is NoteItemLoaded) {
          if (state.notes.isEmpty) {
            return _buildEmpty(context);
          }
          return RefreshIndicator(
            onRefresh: () => context.read<NoteItemCubit>().loadAll(),
            child: _StaggeredNotesGrid(
              notes: state.notes,
              onEdit: (note) => _openForm(context, note),
              onDelete: (note) => _confirmDelete(context, note),
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: const BoxDecoration(
              color: AppColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.sticky_note_2_outlined, size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.base),
          const Text('No notes yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          const Text('Capture your thoughts and ideas',
              style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton.icon(
            onPressed: () => _openForm(context, null),
            icon: const Icon(Icons.add),
            label: const Text('Add Note'),
          ),
        ],
      ),
    );
  }

  Future<void> _openForm(BuildContext context, NoteItem? note) async {
    final cubit = context.read<NoteItemCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: NoteFormPage(note: note),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  Future<void> _confirmDelete(BuildContext context, NoteItem note) async {
    final cubit = context.read<NoteItemCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Note'),
        content: Text('Delete "${note.title}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      cubit.deleteNote(note.id);
      cubit.loadAll();
    }
  }
}

/// Custom 2-column staggered grid with max-height cap per item
class _StaggeredNotesGrid extends StatelessWidget {
  final List<NoteItem> notes;
  final void Function(NoteItem) onEdit;
  final void Function(NoteItem) onDelete;

  const _StaggeredNotesGrid({
    required this.notes,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    // Assign random heights within range for staggered effect
    final rng = Random(42);
    final heights = List.generate(
      notes.length,
      (i) => 120.0 + rng.nextInt(120).toDouble(), // 120–240 px
    );

    // Build two columns
    final col0 = <int>[];
    final col1 = <int>[];
    for (int i = 0; i < notes.length; i++) {
      if (i % 2 == 0) { col0.add(i); } else { col1.add(i); }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.base, AppSpacing.base, AppSpacing.base, 100),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              children: col0.map((i) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _NoteCard(
                  note: notes[i],
                  height: heights[i],
                  onEdit: () => onEdit(notes[i]),
                  onDelete: () => onDelete(notes[i]),
                ),
              )).toList(),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Column(
              children: col1.map((i) => Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: _NoteCard(
                  note: notes[i],
                  height: heights[i],
                  onEdit: () => onEdit(notes[i]),
                  onDelete: () => onDelete(notes[i]),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _NoteCard extends StatelessWidget {
  final NoteItem note;
  final double height;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _NoteCard({
    required this.note,
    required this.height,
    required this.onEdit,
    required this.onDelete,
  });

  Color get _bg {
    final idx = note.colorIndex.clamp(0, _noteColors.length - 1);
    return _noteColors[idx];
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onEdit,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: AppRadius.borderXl,
          border: Border.all(color: Colors.black.withValues(alpha: 0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Image if present
            if (note.imagePath != null)
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
                child: Image.file(
                  File(note.imagePath!),
                  width: double.infinity,
                  height: height * 0.5,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const SizedBox(),
                ),
              ),
            // Content
            Positioned.fill(
              top: note.imagePath != null ? height * 0.5 - 8 : 0,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      note.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Expanded(
                      child: Text(
                        note.content,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                        overflow: TextOverflow.fade,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Menu
            Positioned(
              top: 4,
              right: 4,
              child: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded, size: 18, color: AppColors.textSecondary),
                shape: RoundedRectangleBorder(borderRadius: AppRadius.borderLg),
                onSelected: (v) {
                  if (v == 'edit') onEdit();
                  if (v == 'delete') onDelete();
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(children: [
                      Icon(Icons.edit_outlined, size: 18),
                      SizedBox(width: 8),
                      Text('Edit'),
                    ]),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(children: [
                      Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                      SizedBox(width: 8),
                      Text('Delete', style: TextStyle(color: AppColors.error)),
                    ]),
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

