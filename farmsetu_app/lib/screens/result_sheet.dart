import 'package:flutter/material.dart';
import '../theme/tokens.dart';

class ResultSheet extends StatelessWidget {
  final String fertilizer;
  final String pesticide;

  const ResultSheet({super.key, required this.fertilizer, required this.pesticide});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.xl)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 48, height: 5, decoration: BoxDecoration(
            color: Colors.black12, borderRadius: BorderRadius.circular(3),
          )),
          const SizedBox(height: AppSpacing.lg),
          const Text("Prediction Results", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(child: _tile("Fertilizer", "$fertilizer kg/ha", Icons.local_florist)),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: _tile("Pesticide", "$pesticide L/ha", Icons.bug_report)),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      ),
    );
  }

  Widget _tile(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(color: Colors.black54)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          )),
        ],
      ),
    );
  }
}
