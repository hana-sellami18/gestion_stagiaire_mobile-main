import 'package:flutter/material.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../data/models/stagiaire_model.dart';

class EncadrantCard extends StatelessWidget {
  final EncadrantModel? encadrant;
  const EncadrantCard({super.key, this.encadrant});

  String get _initials {
    if (encadrant == null) return '?';
    final parts = encadrant!.nomComplet.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return encadrant!.nomComplet.substring(0, 2).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle('MON ENCADRANT'),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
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
          child: encadrant == null
              ? _buildEmpty()
              : _buildEncadrant(),
        ),
      ],
    );
  }

  Widget _buildEmpty() {
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.border),
          ),
          child: const Icon(
            Icons.person_outline_rounded,
            color: AppTheme.textLight,
            size: 24,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Aucun encadrant affecté',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.textPrimary,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'En attente d\'affectation par le RH',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 12,
                  color: AppTheme.textSecond,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEncadrant() {
    return Column(
      children: [
        Row(
          children: [

            // Avatar
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFF1E3A5F),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Center(
                child: Text(
                  _initials,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    encadrant!.nomComplet,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    encadrant!.email,
                    style: const TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      color: AppTheme.textSecond,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),

            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: AppTheme.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.mail_outline_rounded,
                color: AppTheme.primary,
                size: 18,
              ),
            ),
          ],
        ),

        const SizedBox(height: 16),

        // Infos ligne
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTheme.background,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              _buildInfo(Icons.business_outlined, 'Département', 'Dev AI'),
              _buildDivider(),
              _buildInfo(Icons.people_outline_rounded,
                  'Stagiaires', '3 assignés'),
              _buildDivider(),
              _buildInfo(Icons.circle_rounded, 'Statut', 'Disponible',
                  isStatus: true),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfo(IconData icon, String label, String value,
      {bool isStatus = false}) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon,
              size: 16,
              color: isStatus ? AppTheme.success : AppTheme.textSecond),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 10,
              color: AppTheme.textSecond,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: isStatus ? AppTheme.success : AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      width: 1,
      height: 36,
      color: AppTheme.border,
    );
  }
}

Widget _buildSectionTitle(String title) {
  return Text(
    title,
    style: const TextStyle(
      fontFamily: 'Poppins',
      fontSize: 11,
      fontWeight: FontWeight.w800,
      color: AppTheme.textSecond,
      letterSpacing: 1.2,
    ),
  );
}