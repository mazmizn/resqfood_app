import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class UmkmLoginScreen extends StatefulWidget {
  const UmkmLoginScreen({super.key});

  @override
  State<UmkmLoginScreen> createState() => _UmkmLoginScreenState();
}

class _UmkmLoginScreenState extends State<UmkmLoginScreen> {
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 72, 20, 24),
          children: [
            const Text('Welcome back!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            const Text('Log in to your account to continue.',
                style: TextStyle(color: AppColors.pdfMuted)),
            const SizedBox(height: 32),
            const _PdfLabel('Phone Number'),
            const SizedBox(height: 8),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(hintText: '0812 3456 7890'),
            ),
            const SizedBox(height: 18),
            const _PdfLabel('Password'),
            const SizedBox(height: 8),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                hintText: 'Enter password',
                suffixIcon: Icon(Icons.visibility_outlined, size: 19),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizedBox(
                  width: 20,
                  height: 20,
                  child: Checkbox(
                    value: false,
                    onChanged: (_) {},
                    side: const BorderSide(color: AppColors.pdfBorder),
                  ),
                ),
                const SizedBox(width: 6),
                const Text('Remember me'),
                const Spacer(),
                TextButton(
                  onPressed: () => _message(context, 'Fitur lupa password'),
                  child: const Text('Forgot password??',
                      style: TextStyle(color: AppColors.pdfText)),
                ),
              ],
            ),
            const SizedBox(height: 270),
            _PdfButton(
              label: 'Login',
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const UmkmHomeScreen()),
              ),
            ),
            const SizedBox(height: 10),
            Center(
              child: TextButton(
                onPressed: () => _message(context, 'Form pendaftaran'),
                child: const Text.rich(
                  TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: AppColors.pdfText),
                    children: [
                      TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UmkmHomeScreen extends StatefulWidget {
  const UmkmHomeScreen({super.key});

  @override
  State<UmkmHomeScreen> createState() => _UmkmHomeScreenState();
}

class _UmkmHomeScreenState extends State<UmkmHomeScreen> {
  int selectedIndex = 0;
  final tabs = const ['Home', 'Production', 'Rescue', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: const [
            _DashboardPage(),
            _ProductionPage(),
            _RescuePage(),
            _ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: _PdfNavigationBar(
        selectedIndex: selectedIndex,
        onSelected: (index) => setState(() => selectedIndex = index),
      ),
    );
  }
}

class _DashboardPage extends StatelessWidget {
  const _DashboardPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 21,
              backgroundColor: Colors.white,
              child: Icon(Icons.bakery_dining_outlined,
                  color: AppColors.pdfOrange, size: 24),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sweet Crumbs',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Text('Bogor, Indonesia',
                      style: TextStyle(
                          color: AppColors.pdfMuted, fontSize: 12)),
                ],
              ),
            ),
            _RoundIcon(
              icon: Icons.notifications_none_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const _NotificationsPage()),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Good afternoon!',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500)),
        const Text('Here’s today’s bakery update.',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w500)),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search...',
                  prefixIcon: const Icon(Icons.search, size: 21),
                  filled: true,
                  fillColor: Colors.white.withValues(alpha: .7),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const _RoundIcon(icon: Icons.tune_rounded),
          ],
        ),
        const SizedBox(height: 22),
        const _DashboardHeader(title: "Today's Overview", action: 'View Detail'),
        const SizedBox(height: 10),
        const Row(
          children: [
            Expanded(
                child: _OverviewCard(
                    icon: Icons.bar_chart_rounded,
                    value: '65 pcs',
                    label: 'Produced',
                    color: Color(0xFFE6F0FF))),
            SizedBox(width: 8),
            Expanded(
                child: _OverviewCard(
                    icon: Icons.shopping_cart_outlined,
                    value: '53 pcs',
                    label: 'Sold',
                    color: Color(0xFFE4FAF1))),
            SizedBox(width: 8),
            Expanded(
                child: _OverviewCard(
                    icon: Icons.receipt_long_outlined,
                    value: '12 pcs',
                    label: 'Remaining',
                    color: Color(0xFFFFEEE8))),
          ],
        ),
        const SizedBox(height: 20),
        const _DashboardHeader(title: 'Food Rescue', action: 'View All'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _FoodCard(
                title: 'Choco Croissant',
                quantity: '5 pcs',
                time: 'Made at 9:00',
                color: const Color(0xFFF4D2B0),
                icon: Icons.bakery_dining,
                onTap: () => _message(context, 'Choco Croissant dipilih'),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _FoodCard(
                title: 'Raspberry Danish',
                quantity: '2 pcs',
                time: 'Made at 9:00',
                color: const Color(0xFFFFD3C4),
                icon: Icons.cookie_outlined,
                onTap: () => _message(context, 'Raspberry Danish dipilih'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ProductionPage extends StatefulWidget {
  const _ProductionPage();

  @override
  State<_ProductionPage> createState() => _ProductionPageState();
}

class _ProductionPageState extends State<_ProductionPage> {
  String product = 'Select product to produce';
  final quantity = TextEditingController();

  @override
  void dispose() {
    quantity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _WorkflowPage(
        title: 'Start New Production',
        subtitle:
            'Record your production plan and monitor surplus risk\nbased on demand prediction.',
        button: 'Start Production',
        onSubmit: () => _message(context, 'Production plan started'),
        children: [
          _WorkflowDropdown(
            label: 'Product to Produce',
            value: product,
            values: const ['Select product to produce', 'Raspberry Danish', 'Choco Croissant'],
            onChanged: (value) => setState(() => product = value),
          ),
          _WorkflowInput(
              label: 'Production Quantity',
              hint: '0',
              suffix: 'pcs',
              controller: quantity),
          const _WorkflowInput(label: 'Production Date', hint: 'DD/MM/YYYY', icon: Icons.calendar_today_outlined),
          const _WorkflowInput(label: 'Production Time', hint: '10:00 am', icon: Icons.schedule_outlined),
          if (product != 'Select product to produce')
            const Text('Recommended: 20 pcs',
                style: TextStyle(color: AppColors.success, fontSize: 12)),
        ],
      );
}

class _RescuePage extends StatefulWidget {
  const _RescuePage();

  @override
  State<_RescuePage> createState() => _RescuePageState();
}

class _RescuePageState extends State<_RescuePage> {
  String product = 'Choco Croissant';
  String pickup = 'Select pickup method';

  @override
  Widget build(BuildContext context) => _WorkflowPage(
        title: 'Start Rescue',
        subtitle:
            'Provide details about your surplus products and\nchoose their next destination.',
        button: 'Find a Community',
        onSubmit: () => _message(context, 'Searching for a community'),
        children: [
          _WorkflowDropdown(
            label: 'Product Name',
            value: product,
            values: const ['Choco Croissant', 'Raspberry Danish'],
            onChanged: (value) => setState(() => product = value),
          ),
          const _WorkflowInput(label: 'Quantity', hint: '5', suffix: 'pcs'),
          _WorkflowDropdown(
            label: 'Pickup Method',
            value: pickup,
            values: const ['Select pickup method', 'Self Pickup', 'Community Pickup'],
            onChanged: (value) => setState(() => pickup = value),
          ),
          const _WorkflowInput(label: 'Pickup Deadline', hint: '10:00 am', icon: Icons.schedule_outlined),
          const _WorkflowInput(label: 'Notes (Optional)', hint: 'Add any additional notes...', maxLines: 3),
        ],
      );
}

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
      children: [
        const Row(
          children: [
            Icon(Icons.arrow_back, size: 22),
            SizedBox(width: 14),
            Text('Profile',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 24),
        const Center(
          child: CircleAvatar(
            radius: 42,
            backgroundColor: Colors.white,
            child: Icon(Icons.bakery_dining_outlined,
                color: AppColors.pdfOrange, size: 44),
          ),
        ),
        const SizedBox(height: 10),
        const Center(
            child: Text('Sweet Crumbs',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600))),
        const Center(
            child: Text('Bogor, Indonesia',
                style: TextStyle(color: AppColors.pdfMuted))),
        const SizedBox(height: 26),
        const _ProfileField(label: 'Business Name', value: 'Sweet Crumbs'),
        const _ProfileField(label: 'Phone Number', value: '0812 3456 7890'),
        const _ProfileField(
            label: 'Email Address', value: 'sweetcrumbs@email.com'),
        const _ProfileField(
            label: 'Business Address', value: 'Bogor, Indonesia'),
        const SizedBox(height: 10),
        _PdfButton(
          label: 'Edit Profile',
          onPressed: () => _message(context, 'Profile editing enabled'),
        ),
      ],
    );
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PdfLabel(label),
            const SizedBox(height: 7),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Text(value),
            ),
          ],
        ),
      );
}

class _WorkflowPage extends StatelessWidget {
  const _WorkflowPage(
      {required this.title,
      required this.subtitle,
      required this.children,
      required this.button,
      required this.onSubmit});
  final String title;
  final String subtitle;
  final List<Widget> children;
  final String button;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          const Align(
              alignment: Alignment.centerLeft,
              child: Icon(Icons.arrow_back, size: 22)),
          const SizedBox(height: 22),
          Text(title,
              style:
                  const TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(color: AppColors.pdfMuted, height: 1.4)),
          const SizedBox(height: 24),
          ...children,
          const SizedBox(height: 92),
          _WorkflowButton(label: button, onPressed: onSubmit),
        ],
      );
}

class _WorkflowDropdown extends StatelessWidget {
  const _WorkflowDropdown(
      {required this.label,
      required this.value,
      required this.values,
      required this.onChanged});
  final String label;
  final String value;
  final List<String> values;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PdfLabel(label),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: value,
              items: values
                  .map((item) =>
                      DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (item) {
                if (item != null) onChanged(item);
              },
              icon: const Icon(Icons.keyboard_arrow_down, size: 20),
            ),
          ],
        ),
      );
}

class _WorkflowInput extends StatelessWidget {
  const _WorkflowInput(
      {required this.label,
      required this.hint,
      this.suffix,
      this.icon,
      this.controller,
      this.maxLines = 1});
  final String label;
  final String hint;
  final String? suffix;
  final IconData? icon;
  final TextEditingController? controller;
  final int maxLines;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _PdfLabel(label),
            const SizedBox(height: 8),
            TextField(
              controller: controller,
              maxLines: maxLines,
              keyboardType:
                  label.contains('Quantity') ? TextInputType.number : null,
              decoration: InputDecoration(
                hintText: hint,
                suffixText: suffix,
                suffixIcon: icon == null ? null : Icon(icon, size: 18),
              ),
            ),
          ],
        ),
      );
}

class _WorkflowButton extends StatelessWidget {
  const _WorkflowButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 48,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.pdfText,
              foregroundColor: Colors.white,
              shape: const StadiumBorder()),
          child: Text(label),
        ),
      );
}

class _NotificationsPage extends StatefulWidget {
  const _NotificationsPage();

  @override
  State<_NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<_NotificationsPage> {
  int filter = 0;
  final filters = const ['All', 'Today', 'Earlier'];

  @override
  Widget build(BuildContext context) => Scaffold(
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
                  const Text('Notifications',
                      style:
                          TextStyle(fontSize: 22, fontWeight: FontWeight.w500)),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: filters
                    .asMap()
                    .entries
                    .map((entry) => Expanded(
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => filter = entry.key),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                color: filter == entry.key
                                    ? AppColors.pdfText
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(entry.value,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: filter == entry.key
                                          ? Colors.white
                                          : AppColors.pdfMuted,
                                      fontSize: 12)),
                            ),
                          ),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 22),
              const Text('Today, Sep 13',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              const _NotificationTile(
                  icon: Icons.auto_awesome,
                  title: 'Production recommendation is ready',
                  detail: 'Your demand prediction has been updated.',
                  time: '10:24 AM'),
              const _NotificationTile(
                  icon: Icons.volunteer_activism_outlined,
                  title: 'New rescue request',
                  detail: 'A community wants to collect your surplus.',
                  time: '09:10 AM'),
              const SizedBox(height: 16),
              const Text('Earlier',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),
              const _NotificationTile(
                  icon: Icons.check_circle_outline,
                  title: 'Rescue completed',
                  detail: 'Your food rescue was successfully collected.',
                  time: 'Yesterday'),
            ],
          ),
        ),
      );
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile(
      {required this.icon,
      required this.title,
      required this.detail,
      required this.time});
  final IconData icon;
  final String title;
  final String detail;
  final String time;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
                backgroundColor: const Color(0xFFFFEEE8),
                child: Icon(icon, color: AppColors.pdfOrange, size: 19)),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(detail,
                      style: const TextStyle(
                          color: AppColors.pdfMuted, fontSize: 12)),
                ],
              ),
            ),
            Text(time,
                style: const TextStyle(
                    color: AppColors.pdfMuted, fontSize: 10)),
          ],
        ),
      );
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.title, required this.action});
  final String title;
  final String action;

  @override
  Widget build(BuildContext context) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          Text(action, style: const TextStyle(fontSize: 12)),
        ],
      );
}

class _OverviewCard extends StatelessWidget {
  const _OverviewCard(
      {required this.icon,
      required this.value,
      required this.label,
      required this.color});
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(10, 12, 8, 12),
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(15)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
                radius: 16,
                backgroundColor: color,
                child: Icon(icon, size: 17, color: AppColors.pdfText)),
            const SizedBox(height: 13),
            Text(value,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text(label,
                style: const TextStyle(color: AppColors.pdfMuted, fontSize: 11)),
          ],
        ),
      );
}

class _FoodCard extends StatelessWidget {
  const _FoodCard(
      {required this.title,
      required this.quantity,
      required this.time,
      required this.color,
      required this.icon,
      required this.onTap});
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
            color: Colors.white, borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 102,
              decoration: BoxDecoration(
                  color: color, borderRadius: BorderRadius.circular(12)),
              child: Center(child: Icon(icon, size: 66, color: Colors.white)),
            ),
            const SizedBox(height: 9),
            Text(title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 3),
            Row(
              children: [
                Text(quantity,
                    style: const TextStyle(
                        color: AppColors.pdfMuted, fontSize: 11)),
                const Spacer(),
                Text(time,
                    style: const TextStyle(
                        color: AppColors.pdfMuted, fontSize: 10)),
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
              color: Colors.white, shape: BoxShape.circle),
          child: Icon(icon, size: 21),
        ),
      );
}

class _PdfNavigationBar extends StatelessWidget {
  const _PdfNavigationBar(
      {required this.selectedIndex, required this.onSelected});
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
            color: AppColors.pdfText, borderRadius: BorderRadius.circular(30)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(index: 0, icon: Icons.home_outlined, label: 'Home',
                selectedIndex: selectedIndex, onSelected: onSelected),
            _NavItem(index: 1, icon: Icons.bar_chart_outlined,
                label: 'Production',
                selectedIndex: selectedIndex, onSelected: onSelected),
            _NavItem(index: 2, icon: Icons.explore_outlined,
                label: 'Rescue',
                selectedIndex: selectedIndex, onSelected: onSelected),
            _NavItem(index: 3, icon: Icons.person_outline,
                label: 'Profile',
                selectedIndex: selectedIndex, onSelected: onSelected),
          ],
        ),
      );
}

class _NavItem extends StatelessWidget {
  const _NavItem(
      {required this.index,
      required this.icon,
      required this.selectedIndex,
      required this.onSelected,
      this.label});
  final int index;
  final IconData icon;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final selected = index == selectedIndex;
    final child = Icon(icon, color: selected ? AppColors.pdfText : Colors.white);
    return InkWell(
      onTap: () => onSelected(index),
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: EdgeInsets.symmetric(horizontal: selected ? 18 : 10, vertical: 9),
        decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(24)),
        child: Row(children: [
          child,
          if (selected && label != null) ...[
            const SizedBox(width: 7),
            Text(label!, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ]),
      ),
    );
  }
}

class _PdfLabel extends StatelessWidget {
  const _PdfLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) =>
      Text(text, style: const TextStyle(fontSize: 13));
}

class _PdfButton extends StatelessWidget {
  const _PdfButton({required this.label, required this.onPressed, this.height});
  final String label;
  final VoidCallback onPressed;
  final double? height;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: height ?? 48,
        width: double.infinity,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
              backgroundColor: AppColors.pdfText,
              foregroundColor: Colors.white,
              shape: const StadiumBorder()),
          child: Text(label),
        ),
      );
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
