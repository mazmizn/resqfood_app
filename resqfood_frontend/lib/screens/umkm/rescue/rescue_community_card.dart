part of '../../umkm_home_screen.dart';

class _CommunityCard extends StatelessWidget {
  const _CommunityCard();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Color(0xFF00C878),
                child: Icon(Icons.volunteer_activism, color: Colors.white),
              ),
              Spacer(),
              Icon(Icons.north_east),
            ],
          ),
          SizedBox(height: 14),
          Text(
            'Yayasan Harapan',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 8),
          Text(
            l10n.text('community_description'),
            style: TextStyle(color: AppColors.pdfMuted, height: 1.4),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.location_on_outlined,
                size: 18,
                color: AppColors.pdfMuted,
              ),
              SizedBox(width: 5),
              Text(
                l10n.text('location'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.phone_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                '0812 3456 7890',
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('non_profit'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
              Spacer(),
              Icon(Icons.groups_outlined, size: 18, color: AppColors.pdfMuted),
              SizedBox(width: 5),
              Text(
                l10n.text('beneficiaries'),
                style: TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
