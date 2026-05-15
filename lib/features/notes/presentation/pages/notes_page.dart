import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/foundation/theme/theme.dart';
import '../../../../shared/dependencies/injection.dart';
import '../cubit/link_cubit.dart';
import '../cubit/note_item_cubit.dart';
import '../cubit/plan_cubit.dart';
import 'links_sub_page.dart';
import 'notes_grid_sub_page.dart';
import 'plans_sub_page.dart';
import 'link_form_page.dart';
import 'note_form_page.dart';
import 'plan_form_page.dart';

class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => LinkCubit(
            getAll: getIt(),
            getById: getIt(),
            create: getIt(),
            update: getIt(),
            delete: getIt(),
          )..loadAll(),
        ),
        BlocProvider(
          create: (_) => NoteItemCubit(
            getAll: getIt(),
            getById: getIt(),
            create: getIt(),
            update: getIt(),
            delete: getIt(),
          )..loadAll(),
        ),
        BlocProvider(
          create: (_) => PlanCubit(
            getAll: getIt(),
            getById: getIt(),
            create: getIt(),
            update: getIt(),
            delete: getIt(),
          )..loadAll(),
        ),
      ],
      child: const _NotesView(),
    );
  }
}

class _NotesView extends StatefulWidget {
  const _NotesView();

  @override
  State<_NotesView> createState() => _NotesViewState();
}

class _NotesViewState extends State<_NotesView> {
  int _selectedSection = 0;

  static const _sections = [
    _SectionItem(
      icon: Icons.link_rounded,
      label: 'Links',
    ),
    _SectionItem(
      icon: Icons.sticky_note_2_outlined,
      label: 'Notes',
    ),
    _SectionItem(
      icon: Icons.event_outlined,
      label: 'Plans',
    ),
  ];

  String get _title => _sections[_selectedSection].label;

  void _onFabPressed() {
    switch (_selectedSection) {
      case 0:
        _openLinkForm();
        break;
      case 1:
        _openNoteForm();
        break;
      case 2:
        _openPlanForm();
        break;
    }
  }

  Future<void> _openLinkForm() async {
    final cubit = context.read<LinkCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: const LinkFormPage(),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  Future<void> _openNoteForm() async {
    final cubit = context.read<NoteItemCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: const NoteFormPage(),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  Future<void> _openPlanForm() async {
    final cubit = context.read<PlanCubit>();
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: cubit,
          child: const PlanFormPage(),
        ),
      ),
    );
    if (result == true) cubit.loadAll();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final sidebarBg = isDark ? const Color(0xFF1A1A2E) : const Color(0xFFF8F9FE);
    final borderColor = isDark ? Colors.white12 : AppColors.border;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(_title),
        elevation: 0,
      ),
      body: Row(
        children: [
          // ── Side nav (icon only) ──────────────────────────────────────────
          Container(
            width: 64,
            decoration: BoxDecoration(
              color: sidebarBg,
              border: Border(
                right: BorderSide(color: borderColor, width: 1),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.base),
                  ...List.generate(_sections.length, (i) {
                    final isSelected = _selectedSection == i;
                    return _NavIconItem(
                      icon: _sections[i].icon,
                      label: _sections[i].label,
                      isSelected: isSelected,
                      onTap: () => setState(() => _selectedSection = i),
                    );
                  }),
                ],
              ),
            ),
          ),
          // ── Content area ──────────────────────────────────────────────────
          Expanded(
            child: IndexedStack(
              index: _selectedSection,
              children: const [
                LinksSubPage(),
                NotesGridSubPage(),
                PlansSubPage(),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onFabPressed,
        tooltip: 'Add ${_title.toLowerCase()}',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

class _NavIconItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavIconItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Tooltip(
        message: label,
        preferBelow: false,
        child: GestureDetector(
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.primary.withValues(alpha: 0.12) : Colors.transparent,
              borderRadius: AppRadius.borderMd,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(
                  icon,
                  size: 22,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
                if (isSelected)
                  Positioned(
                    left: 0,
                    top: 8,
                    bottom: 8,
                    child: Container(
                      width: 3,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionItem {
  final IconData icon;
  final String label;
  const _SectionItem({required this.icon, required this.label});
}

