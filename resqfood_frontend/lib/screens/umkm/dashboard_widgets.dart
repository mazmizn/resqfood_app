part of '../umkm_home_screen.dart';

class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage();

  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  int filter = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filters = [
      l10n.text('all'),
      l10n.text('today'),
      l10n.text('earlier'),
    ];
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Icon(Icons.arrow_back, size: 22),
                ),
                const SizedBox(width: 14),
                Text(
                  l10n.text('notifications'),
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: filters
                  .asMap()
                  .entries
                  .map(
                    (entry) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => filter = entry.key),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 11),
                          decoration: BoxDecoration(
                            color: filter == entry.key
                                ? AppColors.pdfText
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            entry.value,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: filter == entry.key
                                  ? Colors.white
                                  : AppColors.pdfMuted,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 22),
            Text(
              l10n.text('today_date'),
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _NotificationTile(
              icon: Icons.auto_awesome,
              title: l10n.text('production_recommendation_ready'),
              detail: l10n.text('demand_prediction_updated'),
              time: '10:24 AM',
            ),
            _NotificationTile(
              icon: Icons.volunteer_activism_outlined,
              title: l10n.text('new_rescue_request'),
              detail: l10n.text('community_collect_surplus'),
              time: '09:10 AM',
            ),
            const SizedBox(height: 16),
            Text(
              l10n.text('earlier'),
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            _NotificationTile(
              icon: Icons.check_circle_outline,
              title: l10n.text('rescue_completed'),
              detail: l10n.text('food_rescue_collected'),
              time: 'Yesterday',
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.icon,
    required this.title,
    required this.detail,
    required this.time,
  });
  final IconData icon;
  final String title;
  final String detail;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          backgroundColor: const Color(0xFFFFEEE8),
          child: Icon(icon, color: AppColors.pdfOrange, size: 19),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                detail,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12),
              ),
            ],
          ),
        ),
        Text(
          time,
          style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
        ),
      ],
    ),
  );
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.title, required this.action, this.onTap});
  final String title;
  final String action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      InkWell(
        onTap: onTap,
        child: Text(
          action,
          style: TextStyle(
            fontSize: 12,
            color: onTap != null ? AppColors.pdfOrange : Colors.black87,
            fontWeight: onTap != null ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    ],
  );
}

class _DashboardRecommendationBanner extends StatelessWidget {
  const _DashboardRecommendationBanner({
    required this.productName,
    required this.recommendedQty,
    required this.category,
    required this.reason,
    this.onTap,
  });

  final String productName;
  final int recommendedQty;
  final String category;
  final String reason;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFBBF7D0), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Color(0xFF16A34A),
                    size: 18,
                  ),
                ),
                const SizedBox(width: 9),
                const Expanded(
                  child: Text(
                    'Rekomendasi Produksi Cerdas',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF16A34A),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0FDF4),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFF86EFAC)),
                  ),
                  child: const Text(
                    'Target Hari Ini',
                    style: TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        productName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        reason,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.pdfMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$recommendedQty',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF16A34A),
                      ),
                    ),
                    const Text(
                      'pcs disarankan',
                      style: TextStyle(fontSize: 10, color: AppColors.pdfMuted),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Buka Tab Produksi & Mulai',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.pdfOrange,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 15,
                  color: AppColors.pdfOrange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard({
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
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(10, 12, 8, 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: color,
          child: Icon(icon, size: 17, color: AppColors.pdfText),
        ),
        const SizedBox(height: 13),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
        ),
      ],
    ),
  );
}

class _FoodCard extends StatelessWidget {
  const _FoodCard({
    required this.title,
    required this.quantity,
    required this.time,
    required this.color,
    required this.icon,
    required this.onTap,
  });
  final String title;
  final String quantity;
  final String time;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 102,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(child: Icon(icon, size: 66, color: Colors.white)),
        ),
        const SizedBox(height: 9),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 3),
        Row(
          children: [
            Text(
              quantity,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11),
            ),
            const Spacer(),
            Text(
              time,
              style: const TextStyle(color: AppColors.pdfMuted, fontSize: 10),
            ),
          ],
        ),
        const SizedBox(height: 9),
        _PdfButton(label: 'Rescue', onPressed: onTap, height: 36),
      ],
    ),
  );
}

class _RoundIcon extends StatelessWidget {
  const _RoundIcon({required this.icon, this.onTap});
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 42,
      height: 42,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: 21),
    ),
  );
}

class _PdfNavigationBar extends StatelessWidget {
  const _PdfNavigationBar({
    required this.selectedIndex,
    required this.onSelected,
  });
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: AppColors.pdfText,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            index: 0,
            icon: Icons.home_outlined,
            label: l10n.text('home'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 1,
            icon: Icons.bar_chart_outlined,
            label: l10n.text('production'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 2,
            icon: Icons.sell_outlined,
            label: 'Penjualan',
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
          _NavItem(
            index: 4,
            icon: Icons.person_outline,
            label: l10n.text('profile'),
            selectedIndex: selectedIndex,
            onSelected: onSelected,
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.index,
    required this.icon,
    required this.selectedIndex,
    required this.onSelected,
    this.label,
  });
  final int index;
  final IconData icon;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final selected = index == selectedIndex;
    final child = Icon(
      icon,
      color: selected ? AppColors.pdfText : Colors.white,
    );
    return InkWell(
      onTap: () => onSelected(index),
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 18 : 10,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            child,
            if (selected && label != null) ...[
              const SizedBox(width: 7),
              Text(label!, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ],
        ),
      ),
    );
  }
}

InputDecoration _authInputDecoration(String hint, {String? errorText, Widget? suffixIcon}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Colors.grey),
  );
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: Colors.grey.shade500),
    errorText: errorText,
    suffixIcon: suffixIcon,
    enabledBorder: border,
    focusedBorder: border.copyWith(borderSide: const BorderSide(color: Colors.black, width: 1.4)),
    errorBorder: border.copyWith(borderSide: const BorderSide(color: Colors.red)),
    focusedErrorBorder: border.copyWith(borderSide: const BorderSide(color: Colors.red, width: 1.4)),
    disabledBorder: border.copyWith(borderSide: BorderSide(color: Colors.grey.shade400)),
  );
}
