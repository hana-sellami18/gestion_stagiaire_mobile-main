import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../data/models/stagiaire_model.dart';
import '../home/progress_card.dart';
import '../home/encadrant_card.dart';
import '../home/recent_tasks_card.dart';

class HomeTab extends StatelessWidget {
  final StagiaireModel dossier;
  const HomeTab({super.key, required this.dossier});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // ── Bannière sujet ───────────────────────────
          _buildSujetCard(),

          const SizedBox(height: 28),

          // ── Progression ──────────────────────────────
          ProgressCard(progress: 0.6),

          const SizedBox(height: 28),

          // ── Encadrant ────────────────────────────────
          EncadrantCard(encadrant: dossier.encadrant),

          const SizedBox(height: 28),

          // ── Activité récente ─────────────────────────
          const RecentTasksCard(),
        ],
      ),
    );
  }

  Widget _buildSujetCard() {
    return Container(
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
      child: IntrinsicHeight(
        child: Row(
          children: [

            // ── Bordure gauche orange ────────────────
            Container(
              width: 4,
              decoration: BoxDecoration(
                color: AppTheme.primary,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomLeft: Radius.circular(18),
                ),
              ),
            ),

            // ── Contenu ──────────────────────────────
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          // Badge statut
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppTheme.primarySoft,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: const BoxDecoration(
                                    color: AppTheme.primary,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Text(
                                  'STAGE EN COURS',
                                  style: TextStyle(
                                    fontFamily: 'Poppins',
                                    color: AppTheme.primary,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Titre sujet
                          Text(
                            dossier.sujet.titre.trim(),
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              color: AppTheme.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),

                          const SizedBox(height: 8),

                          // Dates
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 12,
                                color: AppTheme.textSecond,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '${dossier.dateDebut ?? ''} → ${dossier.dateFin ?? ''}',
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  color: AppTheme.textSecond,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Icône droite
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppTheme.primarySoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.work_outline_rounded,
                        color: AppTheme.primary,
                        size: 22,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
