import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_plan.dart';
import '../cubit/plan_cubit.dart';
import '../states/plan_state.dart';
import 'plan_form_page.dart';

class PlansSubPage extends StatelessWidget {
  const PlansSubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanCubit, PlanState>(
      builder: (context, state) {
        if (state is PlanLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is PlanError) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.error_outline, size: 48, color: AppColors.error),
                const SizedBox(height: AppSpacing.sm),
                Text(state.message),
              ],
            ),
          );
        }
        if (state is PlanLoaded) {
          if (state.plans.isEmpty) return _buildEmpty(context);

          // Group by date
          final now = DateTime.now();
          final upcoming = state.plans
              .where((p) => !p.eventDate.isBefore(DateTime(now.year, now.month, now.day)))
              .toList();
          final past = state.plans
              .where((p) => p.eventDate.isBefore(DateTime(now.year, now.month, now.day)))
              .toList();

          return RefreshIndicator(
            onRefresh: () => context.read<PlanCubit>().loadAll(),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.base, AppSpacing.base, AppSpacing.base, 100),
              children: [
                if (upcoming.isNotEmpty) ...[
                  _buildSectionHeader('Upcoming'),
                  const SizedBox(height: AppSpacing.sm),
                  ...upcoming.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _PlanTile(
                      plan: p,
                      isUpcoming: true,
                      onEdit: () => _openForm(context, p),
                      onDelete: () => _confirmDelete(context, p),
                    ),
                  )),
                ],
                if (past.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.sm),
                  _buildSectionHeader('Past'),
                  const SizedBox(height: AppSpacing.sm),
                  ...past.map((p) => Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: _PlanTile(
                      plan: p,
                      isUpcoming: false,
                      onEdit: () => _openForm(context, p),
                      onDelete: () => _confirmDelete(context, p),
                    ),
                  )),
                ],
              ],
            ),
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: AppColors.textSecondary,
        letterSpacing: 0.5,
      ),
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
            child: const Icon(Icons.event_outlined, size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.base),
          const Text('No plans yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          const Text('Plan your upcoming events',
              style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton.icon(
            onPressed: () => _openForm(context, null),
            icon: const Icon(Icons.add),
            label: const Text('Add Plan'),
          ),
        ],
      ),
    );
  }

  Future<void> _openForm(BuildContext context, NotePlan? plan) async {
    final cubit = context.read<PlanCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: PlanFormPage(plan: plan),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  Future<void> _confirmDelete(BuildContext context, NotePlan plan) async {
    final cubit = context.read<PlanCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Plan'),
        content: Text('Delete "${plan.title}"?'),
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
      cubit.deletePlan(plan.id);
      cubit.loadAll();
    }
  }
}

class _PlanTile extends StatelessWidget {
  final NotePlan plan;
  final bool isUpcoming;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _PlanTile({
    required this.plan,
    required this.isUpcoming,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: AppRadius.borderXl,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppRadius.borderXl,
        child: InkWell(
          borderRadius: AppRadius.borderXl,
          onTap: onEdit,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.base),
            child: Row(
              children: [
                // Date block
                Container(
                  width: 52,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isUpcoming
                          ? [AppColors.primary, AppColors.primaryLight]
                          : [AppColors.textSecondary, AppColors.textHint],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: AppRadius.borderMd,
                  ),
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        DateFormat('MMM').format(plan.eventDate).toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        DateFormat('d').format(plan.eventDate),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                      ),
                      Text(
                        DateFormat('EEE').format(plan.eventDate),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.base),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.access_time_rounded,
                              size: 13, color: AppColors.textSecondary),
                          const SizedBox(width: 4),
                          Text(
                            '${plan.startTime} – ${plan.endTime}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      if (plan.location != null && plan.location!.isNotEmpty) ...[
                        const SizedBox(height: 3),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined,
                                size: 13, color: AppColors.textSecondary),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                plan.location!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                      if (plan.notes != null && plan.notes!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          plan.notes!,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary.withValues(alpha: 0.7),
                            fontStyle: FontStyle.italic,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                // Action menu
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert_rounded, color: AppColors.textSecondary),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

