import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/routes/app_router.dart';
import '../../../core/theme/app_theme.dart';
import '../data/models/stagiaire_encadrant_model.dart';
import '../logic/encadrant_bloc.dart';
import '../logic/encadrant_event.dart';
import '../logic/encadrant_state.dart';

@RoutePage()
class MesStagiairesPage extends StatefulWidget {
  const MesStagiairesPage({super.key});

  @override
  State<MesStagiairesPage> createState() => _MesStagiairesPageState();
}

class _MesStagiairesPageState extends State<MesStagiairesPage> {

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<EncadrantBloc>().add(EncadrantStagiairesRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: BlocBuilder<EncadrantBloc, EncadrantState>(
          builder: (context, state) {
            final filtered = _filter(state.stagiaires);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildStats(state.stagiaires),
                _buildSearchBar(),
                const SizedBox(height: 8),
                Expanded(
                  child: filtered.isEmpty
                      ? _buildEmpty()
                      : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 8),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) =>
                        _buildStagiaireCard(context, filtered[index]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  List<StagiaireEncadrantModel> _filter(List<StagiaireEncadrantModel> stagiaires) {
    if (_searchQuery.isEmpty) return stagiaires;
    return stagiaires
        .where((s) =>
    s.nomComplet.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        s.sujetTitre.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  // ── Header ────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: BlocBuilder<EncadrantBloc, EncadrantState>(
        builder: (context, state) {
          return Row(
            children: [
              GestureDetector(
                onTap: () => context.router.back(),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppTheme.surface,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 16,
                    color: AppTheme.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Mes Stagiaires',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                      letterSpacing: -0.3,
                    ),
                  ),
                  Text(
                    '${state.stagiaires.length} stagiaire(s) affecté(s)',
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      color: AppTheme.textSecond,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  // ── Stats ─────────────────────────────────────────────────
  Widget _buildStats(List<StagiaireEncadrantModel> stagiaires) {
    final termines = stagiaires
        .where((s) => s.progressionGlobale >= 1.0)
        .length;
    final enCours = stagiaires
        .where((s) => s.progressionGlobale < 1.0)
        .length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatChip(
              label: 'En cours',
              value: '$enCours',
              color: AppTheme.primary,
              bgColor: AppTheme.primarySoft,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildStatChip(
              label: 'Terminés',
              value: '$termines',
              color: AppTheme.success,
              bgColor: const Color(0xFFF0FDF4),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildStatChip(
              label: 'Rapports',
              value: '${stagiaires.where((s) => s.rapportDepose).length}',
              color: AppTheme.warning,
              bgColor: const Color(0xFFFFFBEB),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatChip({
    required String label,
    required String value,
    required Color color,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMD),
      ),
      child: Row(
        children: [
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(width: 6),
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

  // ── Search Bar ────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusMD),
          border: Border.all(color: AppTheme.border),
        ),
        child: TextField(
          onChanged: (v) => setState(() => _searchQuery = v),
          style: const TextStyle(
            fontFamily: 'Poppins',
            fontSize: 14,
            color: AppTheme.textPrimary,
          ),
          decoration: const InputDecoration(
            hintText: 'Rechercher un stagiaire...',
            hintStyle: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              color: AppTheme.textLight,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: AppTheme.textLight,
              size: 20,
            ),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  // ── Stagiaire Card ────────────────────────────────────────
  Widget _buildStagiaireCard(BuildContext context, StagiaireEncadrantModel s) {
    return GestureDetector(
      // ✅ Navigation vers DetailStagiairePage
      onTap: () => context.router.push(
        DetailStagiaireRoute(stagiaire: s),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(AppTheme.radiusLG),
          border: Border.all(color: AppTheme.border),
          boxShadow: AppTheme.shadowSM,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Row 1 : Avatar + Infos + Flèche ──────────────
            Row(
              children: [

                // Avatar
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.primarySoft,
                    borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                  ),
                  child: Center(
                    child: Text(
                      s.nomComplet.substring(0, 1).toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Infos
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s.nomComplet,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        s.sujetTitre,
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

                // Flèche ✅ devient orange au tap
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppTheme.primarySoft,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // ── Row 2 : Filière + Rapport ─────────────────────
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    border: Border.all(color: AppTheme.border),
                  ),
                  child: Text(
                    s.filiere,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textSecond,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (s.rapportDepose)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0FDF4),
                      borderRadius: BorderRadius.circular(AppTheme.radiusSM),
                    ),
                    child: const Text(
                      '📄 Rapport déposé',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.success,
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            // ── Row 3 : Progress Bar ───────────────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${s.tachesTerminees}/${s.tachesTotales} tâches',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    color: AppTheme.textSecond,
                  ),
                ),
                Text(
                  '${(s.progressionGlobale * 100).toInt()}%',
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: s.progressionGlobale,
                backgroundColor: AppTheme.border,
                color: AppTheme.primary,
                minHeight: 6,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Empty State ───────────────────────────────────────────
  Widget _buildEmpty() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppTheme.primarySoft,
              borderRadius: BorderRadius.circular(AppTheme.radiusXL),
            ),
            child: const Icon(
              Icons.people_outline_rounded,
              size: 40,
              color: AppTheme.primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Aucun stagiaire trouvé',
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Aucun stagiaire ne correspond\nà votre recherche',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 13,
              color: AppTheme.textSecond,
            ),
          ),
        ],
      ),
    );
  }
}