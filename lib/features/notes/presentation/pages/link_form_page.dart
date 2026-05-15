import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_link.dart';
import '../cubit/link_cubit.dart';
import '../states/link_state.dart';

class LinkFormPage extends StatefulWidget {
  final NoteLink? link;
  const LinkFormPage({super.key, this.link});

  @override
  State<LinkFormPage> createState() => _LinkFormPageState();
}

class _LinkFormPageState extends State<LinkFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _urlCtrl;
  late final TextEditingController _descCtrl;

  bool get isEdit => widget.link != null;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.link?.title ?? '');
    _urlCtrl = TextEditingController(text: widget.link?.url ?? '');
    _descCtrl = TextEditingController(text: widget.link?.description ?? '');
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _urlCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final link = NoteLink(
      id: widget.link?.id ?? 0,
      title: _titleCtrl.text.trim(),
      url: _urlCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      createdAt: widget.link?.createdAt ?? now,
      updatedAt: now,
    );

    if (isEdit) {
      context.read<LinkCubit>().updateLink(link);
    } else {
      context.read<LinkCubit>().addLink(link);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LinkCubit, LinkState>(
      listener: (context, state) {
        if (state is LinkSaved) Navigator.pop(context, true);
        if (state is LinkError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(isEdit ? 'Edit Link' : 'Add Link'),
          actions: [
            BlocBuilder<LinkCubit, LinkState>(
              builder: (context, state) => TextButton(
                onPressed: state is LinkLoading ? null : _submit,
                child: const Text('Save'),
              ),
            ),
          ],
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.base),
            children: [
              _buildField(
                controller: _titleCtrl,
                label: 'Title',
                hint: 'e.g. Flutter Documentation',
                icon: Icons.label_outline,
                validator: (v) => v == null || v.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: AppSpacing.base),
              _buildField(
                controller: _urlCtrl,
                label: 'URL',
                hint: 'https://...',
                icon: Icons.link_rounded,
                keyboardType: TextInputType.url,
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'URL is required';
                  final uri = Uri.tryParse(v.trim());
                  if (uri == null || !uri.hasAbsolutePath) return 'Enter a valid URL';
                  return null;
                },
              ),
              const SizedBox(height: AppSpacing.base),
              _buildField(
                controller: _descCtrl,
                label: 'Description (optional)',
                hint: 'Brief description...',
                icon: Icons.notes_outlined,
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: AppRadius.borderLg),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.borderLg,
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.borderLg,
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        filled: true,
        fillColor: Theme.of(context).cardColor,
      ),
    );
  }
}

