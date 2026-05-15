import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_plan.dart';
import '../cubit/plan_cubit.dart';
import '../states/plan_state.dart';

class PlanFormPage extends StatefulWidget {
  final NotePlan? plan;
  const PlanFormPage({super.key, this.plan});

  @override
  State<PlanFormPage> createState() => _PlanFormPageState();
}

class _PlanFormPageState extends State<PlanFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _locationCtrl;
  late final TextEditingController _notesCtrl;

  DateTime _eventDate = DateTime.now();
  TimeOfDay _startTime = const TimeOfDay(hour: 9, minute: 0);
  TimeOfDay _endTime = const TimeOfDay(hour: 10, minute: 0);

  bool get isEdit => widget.plan != null;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.plan?.title ?? '');
    _locationCtrl = TextEditingController(text: widget.plan?.location ?? '');
    _notesCtrl = TextEditingController(text: widget.plan?.notes ?? '');

    if (widget.plan != null) {
      _eventDate = widget.plan!.eventDate;
      _startTime = _parseTime(widget.plan!.startTime);
      _endTime = _parseTime(widget.plan!.endTime);
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _locationCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  TimeOfDay _parseTime(String time) {
    final parts = time.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }

  String _formatTime(TimeOfDay time) =>
      '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _eventDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked != null) setState(() => _eventDate = picked);
  }

  Future<void> _pickStartTime() async {
    final picked = await showTimePicker(context: context, initialTime: _startTime);
    if (picked != null) setState(() => _startTime = picked);
  }

  Future<void> _pickEndTime() async {
    final picked = await showTimePicker(context: context, initialTime: _endTime);
    if (picked != null) setState(() => _endTime = picked);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final plan = NotePlan(
      id: widget.plan?.id ?? 0,
      title: _titleCtrl.text.trim(),
      eventDate: _eventDate,
      location: _locationCtrl.text.trim().isEmpty ? null : _locationCtrl.text.trim(),
      startTime: _formatTime(_startTime),
      endTime: _formatTime(_endTime),
      notes: _notesCtrl.text.trim().isEmpty ? null : _notesCtrl.text.trim(),
      createdAt: widget.plan?.createdAt ?? now,
      updatedAt: now,
    );
    if (isEdit) {
      context.read<PlanCubit>().updatePlan(plan);
    } else {
      context.read<PlanCubit>().addPlan(plan);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PlanCubit, PlanState>(
      listener: (context, state) {
        if (state is PlanSaved) Navigator.pop(context, true);
        if (state is PlanError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: AppColors.error),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text(isEdit ? 'Edit Plan' : 'New Plan'),
          actions: [
            BlocBuilder<PlanCubit, PlanState>(
              builder: (context, state) => TextButton.icon(
                onPressed: state is PlanLoading ? null : _submit,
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
              // Title
              _buildTextField(
                controller: _titleCtrl,
                label: 'Event Title',
                hint: 'e.g. Team Meeting',
                icon: Icons.event_outlined,
                validator: (v) => v == null || v.trim().isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: AppSpacing.base),

              // Date
              _buildTappableField(
                label: 'Date',
                value: DateFormat('EEE, d MMM yyyy').format(_eventDate),
                icon: Icons.calendar_today_outlined,
                onTap: _pickDate,
              ),
              const SizedBox(height: AppSpacing.base),

              // Start & End Time
              Row(
                children: [
                  Expanded(
                    child: _buildTappableField(
                      label: 'Start Time',
                      value: _startTime.format(context),
                      icon: Icons.access_time_outlined,
                      onTap: _pickStartTime,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _buildTappableField(
                      label: 'End Time',
                      value: _endTime.format(context),
                      icon: Icons.access_time_filled_outlined,
                      onTap: _pickEndTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.base),

              // Location
              _buildTextField(
                controller: _locationCtrl,
                label: 'Location (optional)',
                hint: 'e.g. Office Room 3',
                icon: Icons.location_on_outlined,
              ),
              const SizedBox(height: AppSpacing.base),

              // Notes
              _buildTextField(
                controller: _notesCtrl,
                label: 'Notes (optional)',
                hint: 'Additional details...',
                icon: Icons.notes_outlined,
                maxLines: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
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

  Widget _buildTappableField({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.base,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: AppRadius.borderLg,
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppColors.primary),
            const SizedBox(width: AppSpacing.sm),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                const SizedBox(height: 2),
                Text(value,
                    style: const TextStyle(fontWeight: FontWeight.w500)),
              ],
            ),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded, color: AppColors.textHint),
          ],
        ),
      ),
    );
  }
}

