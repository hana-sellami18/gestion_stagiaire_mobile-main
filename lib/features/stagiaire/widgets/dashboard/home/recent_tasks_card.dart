import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../data/models/tache_model.dart';

class RecentTasksCard extends StatelessWidget {
  const RecentTasksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final recent = fakeTaches.take(4).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ── Header section ───────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'ACTIVITÉ RÉCENTE',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: AppTheme.textSecond,
                letterSpacing: 1.2,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Voir tout →',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // ── Liste tâches ─────────────────────────────
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x08000000),
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: recent.asMap().entries.map((e) {
              return _TaskRow(
                tache: e.value,
                isLast: e.key == recent.length - 1,
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 28),

        // ── Accès rapide ─────────────────────────────
        const Text(
          'ACCÈS RAPIDE',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: AppTheme.textSecond,
            letterSpacing: 1.2,
          ),
        ),

        const SizedBox(height: 16),

        Row(
          children: [
            _buildQuickAccess(
              Icons.dashboard_rounded,
              'GS Board',
              'Kanban · Toutes les tâches',
              const Color(0xFF6366F1),
              const Color(0xFFF0F0FF),
            ),
            const SizedBox(width: 12),
            _buildQuickAccess(
              Icons.description_outlined,
              'Rapport',
              'PDF · Déposer/consulter',
              AppTheme.primary,
              AppTheme.primarySoft,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAccess(
      IconData icon,
      String label,
      String sub,
      Color color,
      Color bgColor,
      ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppTheme.border),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 16,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              sub,
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 11,
                color: AppTheme.textSecond,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Task Row ──────────────────────────────────────────────
class _TaskRow extends StatelessWidget {
  final Tache tache;
  final bool isLast;
  const _TaskRow({required this.tache, required this.isLast});

  Color get _color {
    switch (tache.statut) {
      case TacheStatut.terminee: return AppTheme.success;
      case TacheStatut.enCours: return AppTheme.primary;
      default: return const Color(0xFF94A3B8);
    }
  }

  Color get _bgColor {
    switch (tache.statut) {
      case TacheStatut.terminee: return const Color(0xFFF0FDF4);
      case TacheStatut.enCours: return AppTheme.primarySoft;
      default: return const Color(0xFFF8FAFC);
    }
  }

  String get _label {
    switch (tache.statut) {
      case TacheStatut.terminee: return 'Terminé';
      case TacheStatut.enCours: return 'En cours';
      default: return 'À faire';
    }
  }

  IconData get _icon {
    switch (tache.statut) {
      case TacheStatut.terminee: return Icons.check_circle_rounded;
      case TacheStatut.enCours: return Icons.timelapse_rounded;
      default: return Icons.radio_button_unchecked_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDone = tache.statut == TacheStatut.terminee;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: 18, vertical: 14),
          child: Row(
            children: [

              // Icône
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(_icon, color: _color, size: 17),
              ),

              const SizedBox(width: 14),

              // Titre + clé
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tache.titre,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: isDone
                            ? AppTheme.textLight
                            : AppTheme.textPrimary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        decoration:
                        isDone ? TextDecoration.lineThrough : null,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      tache.issueKey,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        color: AppTheme.textLight,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Badge
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _bgColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _label,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: _color,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 18,
            endIndent: 18,
            color: AppTheme.border,
          ),
      ],
    );
  }
}