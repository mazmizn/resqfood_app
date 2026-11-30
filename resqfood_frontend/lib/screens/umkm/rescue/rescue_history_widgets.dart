part of '../../umkm_home_screen.dart';

class _RescueFilter extends StatelessWidget {
  const _RescueFilter({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
            ),
          ),
          const Icon(Icons.keyboard_arrow_down, size: 18),
        ],
      ),
    );
  }
}

class _RescueHistoryCard extends StatelessWidget {
  const _RescueHistoryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 18),
              SizedBox(width: 8),
              Text(
                'Sep 14, 2026 10:00 am',
                style: TextStyle(color: AppColors.pdfMuted),
              ),
              Spacer(),
              _RescueStatusBadge(),
            ],
          ),
          SizedBox(height: 18),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 4),
          Text(
            '10 pcs rescued',
            style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _RescueStatusBadge extends StatelessWidget {
  const _RescueStatusBadge();

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFE6FFF3),
      borderRadius: BorderRadius.circular(18),
    ),
    child: const Text(
      'Completed',
      style: TextStyle(color: AppColors.success, fontSize: 12),
    ),
  );
}

