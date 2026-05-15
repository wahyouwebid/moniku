import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_item.dart';
import '../cubit/note_item_cubit.dart';
import '../states/note_item_state.dart';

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

class NoteFormPage extends StatefulWidget {
  final NoteItem? note;
  const NoteFormPage({super.key, this.note});

  @override
  State<NoteFormPage> createState() => _NoteFormPageState();
}

class _NoteFormPageState extends State<NoteFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _contentCtrl;
  String? _imagePath;
  int _colorIndex = 0;

  bool get isEdit => widget.note != null;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.note?.title ?? '');
    _contentCtrl = TextEditingController(text: widget.note?.content ?? '');
    _imagePath = widget.note?.imagePath;
    _colorIndex = widget.note?.colorIndex ?? 0;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() => _imagePath = picked.path);
    }
  }

  void _removeImage() => setState(() => _imagePath = null);

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final note = NoteItem(
      id: widget.note?.id ?? 0,
      title: _titleCtrl.text.trim(),
      content: _contentCtrl.text.trim(),
      imagePath: _imagePath,
      colorIndex: _colorIndex,
      createdAt: widget.note?.createdAt ?? now,
      updatedAt: now,
    );
    if (isEdit) {
      context.read<NoteItemCubit>().updateNote(note);
    } else {
      context.read<NoteItemCubit>().addNote(note);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<NoteItemCubit, NoteItemState>(
      listener: (context, state) {
        if (state is NoteItemSaved) Navigator.pop(context, true);
        if (state is NoteItemError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: _noteColors[_colorIndex].withValues(alpha: 0.3),
        appBar: AppBar(
          backgroundColor: _noteColors[_colorIndex].withValues(alpha: 0.5),
          title: Text(isEdit ? 'Edit Note' : 'New Note'),
          actions: [
            BlocBuilder<NoteItemCubit, NoteItemState>(
              builder: (context, state) => TextButton.icon(
                onPressed: state is NoteItemLoading ? null : _submit,
                icon: const Icon(Icons.check_rounded),
                label: const Text('Save'),
              ),
            ),
          ],
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.base),
            children: [
              // Color picker
              _buildColorPicker(),
              const SizedBox(height: AppSpacing.base),
              // Title
              TextFormField(
                controller: _titleCtrl,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  hintText: 'Title',
                  border: InputBorder.none,
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.5),
                  contentPadding: const EdgeInsets.all(AppSpacing.base),
                ),
                validator: (v) => v == null || v.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: AppSpacing.sm),
              // Content
              TextFormField(
                controller: _contentCtrl,
                maxLines: null,
                minLines: 5,
                decoration: InputDecoration(
                  hintText: 'Write your note here...',
                  border: InputBorder.none,
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: 0.5),
                  contentPadding: const EdgeInsets.all(AppSpacing.base),
                ),
                validator: (v) => v == null || v.trim().isEmpty ? 'Content is required' : null,
              ),
              const SizedBox(height: AppSpacing.base),
              // Image section
              _buildImageSection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildColorPicker() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.6),
        borderRadius: AppRadius.borderLg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Color', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: List.generate(_noteColors.length, (i) {
              return GestureDetector(
                onTap: () => setState(() => _colorIndex = i),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: _noteColors[i],
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: _colorIndex == i ? AppColors.primary : AppColors.border,
                      width: _colorIndex == i ? 2.5 : 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.1),
                        blurRadius: 4,
                      )
                    ],
                  ),
                  child: _colorIndex == i
                      ? const Icon(Icons.check_rounded, size: 14, color: AppColors.primary)
                      : null,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildImageSection() {
    if (_imagePath != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Image', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
          const SizedBox(height: AppSpacing.sm),
          ClipRRect(
            borderRadius: AppRadius.borderLg,
            child: Stack(
              children: [
                Image.file(
                  File(_imagePath!),
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: _removeImage,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, color: Colors.white, size: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
    return OutlinedButton.icon(
      onPressed: _pickImage,
      icon: const Icon(Icons.add_photo_alternate_outlined),
      label: const Text('Add Image'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 48),
        shape: RoundedRectangleBorder(borderRadius: AppRadius.borderLg),
        side: const BorderSide(color: AppColors.border),
      ),
    );
  }
}

