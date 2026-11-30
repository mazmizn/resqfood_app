part of '../../umkm_home_screen.dart';

class _RescueSummaryCard extends StatelessWidget {
  const _RescueSummaryCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const Spacer(),
          Text(label, style: const TextStyle(color: AppColors.pdfMuted)),
          const SizedBox(height: 2),
          Text('$value pcs', style: const TextStyle(fontSize: 17)),
        ],
      ),
    );
  }
}

class _RescueProductCard extends StatelessWidget {
  const _RescueProductCard({
    required this.title,
    required this.quantity,
    required this.icon,
    required this.onRescue,
  });

  final String title;
  final String quantity;
  final IconData icon;
  final VoidCallback onRescue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      width: 177,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(icon, size: 105, color: AppColors.pdfOrange),
            ),
          ),
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                quantity,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
              const Spacer(),
              Text(
                '${l10n.text('made_at')} 9:00',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 11),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 36,
            width: double.infinity,
            child: FilledButton(
              onPressed: onRescue,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.pdfText,
                shape: const StadiumBorder(),
              ),
              child: Text(l10n.text('rescue')),
            ),
          ),
        ],
      ),
    );
  }
}

