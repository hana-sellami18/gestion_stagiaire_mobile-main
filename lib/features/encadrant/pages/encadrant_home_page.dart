import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../../auth/logic/auth_bloc.dart';
import '../../auth/logic/auth_event.dart';
import '../data/models/tache_encadrant_model.dart';
import '../logic/encadrant_bloc.dart';
import '../logic/encadrant_event.dart';
import '../logic/encadrant_state.dart';

@RoutePage()
class EncadrantHomePage extends StatefulWidget {
  const EncadrantHomePage({super.key});

  @override
  State<EncadrantHomePage> createState() => _EncadrantHomePageState();
}

class _EncadrantHomePageState extends State<EncadrantHomePage> {
  @override
  void initState() {
    super.initState();
    context.read<EncadrantBloc>().add(EncadrantDashboardRequested());
    context.read<EncadrantBloc>().add(EncadrantStagiairesRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: BlocBuilder<EncadrantBloc, EncadrantState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  // ── Header ──────────────────────────────────────
                  _buildHeader(context),

                  const SizedBox(height: 24),

                  // ── Stats Cards ─────────────────────────────────
                  _buildStatsRow(state),

                  const SizedBox(height: 24),

                  // ── Section Mes Stagiaires ───────────────────────
                  _buildSectionTitle('Mes Stagiaires', 'Voir tout', () {
                     context.router.push(MesStagiairesRoute());
                  }),

                  const SizedBox(height: 12),
                  _buildStagiairesList(state),

                  const SizedBox(height: 24),

                  // ── Section Tâches Récentes ──────────────────────
                  _buildSectionTitle('Tâches Récentes', 'Voir tout', () {}),

                  const SizedBox(height: 12),
                  _buildTachesList(state),

                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ── Header ────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Espace Encadrant',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppTheme.textPrimary,
                letterSpacing: -0.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Bienvenue sur votre tableau de bord',
              style: const TextStyle(
                fontFamily: 'Poppins',
                fontSize: 13,
                fontWeight: FontWeight.w400,
                color: AppTheme.textSecond,
              ),
            ),
          ],
        ),

        // ── Avatar + Profile ────────────────────────────────
        GestureDetector(
          onTap: () => context.router.push(const EncadrantProfileRoute()),
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(AppTheme.radiusMD),
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              color: AppTheme.primary,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }

  // ── Stats Row ─────────────────────────────────────────────
  Widget _buildStatsRow(EncadrantState state) {
    final dashboard = state.dashboard;
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.people_outline_rounded,
            label: 'Stagiaires',
            value: '${dashboard?.stagiairesCount ?? 0}',
            color: AppTheme.primary,
            bgColor: AppTheme.primarySoft,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.task_alt_rounded,
            label: 'Tâches créées',
            value: '${dashboard?.tachesCreees ?? 0}',
            color: AppTheme.success,
            bgColor: const Color(0xFFF0FDF4),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.pending_actions_rounded,
            label: 'En attente',
            value: '${dashboard?.tachesEnAttente ?? 0}',
            color: AppTheme.warning,
            bgColor: const Color(0xFFFFFBEB),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(AppTheme.radiusLG),
        border: Border.all(color: AppTheme.border),
        boxShadow: AppTheme.shadowSM,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(AppTheme.radiusSM),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: AppTheme.textPrimary,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecond,
            ),
          ),
        ],
      ),
    );
  }

  // ── Section Title ─────────────────────────────────────────
  Widget _buildSectionTitle(
      String title, String action, VoidCallback onTap) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppTheme.textPrimary,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            '$action →',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.primary,
            ),
          ),
        ),
      ],
    );
  }

  // ── Stagiaires List ───────────────────────────────────────
  Widget _buildStagiairesList(EncadrantState state) {
    final stagiaires = state.stagiaires;

    if (stagiaires.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40),
          child: Column(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(AppTheme.radiusLG),
                ),
                child: const Icon(
                  Icons.people_outline_rounded,
                  color: AppTheme.primary,
                  size: 30,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Aucun stagiaire affecté',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13,
                  color: AppTheme.textSecond,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: stagiaires.take(3).map((s) {
        return GestureDetector(
          onTap: () => context.router.push(
            DetailStagiaireRoute(stagiaire: s),
          ),
          child: Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(AppTheme.radiusLG),
              border: Border.all(color: AppTheme.border),
              boxShadow: AppTheme.shadowSM,
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTheme.primarySoft,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                  ),
                  child: Center(
                    child: Text(
                      s.nomComplet.substring(0, 1),
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.nomComplet,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.sujetTitre,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: AppTheme.textSecond,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: s.progressionGlobale,
                          backgroundColor: AppTheme.border,
                          color: AppTheme.primary,
                          minHeight: 5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${(s.progressionGlobale * 100).toInt()}%',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── Tâches List ───────────────────────────────────────────
  Widget _buildTachesList(EncadrantState state) {
    // Collecte toutes les taches de tous les stagiaires
    final allTaches = state.tachesByStagiaire.values
        .expand((list) => list)
        .toList();

    if (allTaches.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 30),
          child: Text(
            'Aucune tâche créée',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: AppTheme.textSecond,
            ),
          ),
        ),
      );
    }

    final statutColors = {
      'Terminé': AppTheme.success,
      'En cours': AppTheme.primary,
      'À faire': AppTheme.warning,
    };

    final statutBgColors = {
      'Terminé': const Color(0xFFF0FDF4),
      'En cours': AppTheme.primarySoft,
      'À faire': const Color(0xFFFFFBEB),
    };

    return Column(
      children: allTaches.take(3).map((t) {
        final statutLabel = t.statut.uiLabel;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(AppTheme.radiusLG),
            border: Border.all(color: AppTheme.border),
            boxShadow: AppTheme.shadowSM,
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: statutBgColors[statutLabel] ?? AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                ),
                child: Icon(
                  Icons.task_alt_rounded,
                  color: statutColors[statutLabel] ?? AppTheme.primary,
                  size: 18,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.titre,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      t.description,
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: AppTheme.textSecond,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statutBgColors[statutLabel] ?? AppTheme.primarySoft,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                ),
                child: Text(
                  statutLabel,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statutColors[statutLabel] ?? AppTheme.primary,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
