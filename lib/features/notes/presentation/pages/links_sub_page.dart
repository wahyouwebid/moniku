import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../domain/entities/note_link.dart';
import '../cubit/link_cubit.dart';
import '../states/link_state.dart';
import 'link_form_page.dart';

class LinksSubPage extends StatelessWidget {
  const LinksSubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LinkCubit, LinkState>(
      builder: (context, state) {
        if (state is LinkLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is LinkError) {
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
        if (state is LinkLoaded) {
          if (state.links.isEmpty) {
            return _buildEmpty(context);
          }
          return RefreshIndicator(
            onRefresh: () => context.read<LinkCubit>().loadAll(),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.base, AppSpacing.base, AppSpacing.base, 100),
              itemCount: state.links.length,
              separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final link = state.links[index];
                return _LinkTile(
                  link: link,
                  onEdit: () => _openForm(context, link),
                  onDelete: () => _confirmDelete(context, link),
                );
              },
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
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.link_rounded, size: 48, color: AppColors.primary),
          ),
          const SizedBox(height: AppSpacing.base),
          const Text('No links yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xs),
          const Text('Save your favorite links here',
              style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: AppSpacing.xl),
          ElevatedButton.icon(
            onPressed: () => _openForm(context, null),
            icon: const Icon(Icons.add),
            label: const Text('Add Link'),
          ),
        ],
      ),
    );
  }

  Future<void> _openForm(BuildContext context, NoteLink? link) async {
    final cubit = context.read<LinkCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: LinkFormPage(link: link),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  Future<void> _confirmDelete(BuildContext context, NoteLink link) async {
    final cubit = context.read<LinkCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Link'),
        content: Text('Delete "${link.title}"?'),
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
      cubit.deleteLink(link.id);
      cubit.loadAll();
    }
  }
}

class _LinkTile extends StatelessWidget {
  final NoteLink link;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _LinkTile({required this.link, required this.onEdit, required this.onDelete});

  Future<void> _launch() async {
    final uri = Uri.tryParse(link.url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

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
          onTap: _launch,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.base),
            child: Row(
              children: [
                // Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.primary, AppColors.primaryLight],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: AppRadius.borderMd,
                  ),
                  child: const Icon(Icons.link_rounded, color: Colors.white, size: 22),
                ),
                const SizedBox(width: AppSpacing.base),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        link.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        link.url,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (link.description != null && link.description!.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          link.description!,
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                // Actions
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

