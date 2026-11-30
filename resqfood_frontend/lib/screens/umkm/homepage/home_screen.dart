part of '../../umkm_home_screen.dart';


class UmkmHomeScreen extends StatefulWidget {
  const UmkmHomeScreen({super.key});

  @override
  State<UmkmHomeScreen> createState() => _UmkmHomeScreenState();
}

class _UmkmHomeScreenState extends State<UmkmHomeScreen> {
  int selectedIndex = 0;
  final tabs = const ['Home', 'Production', 'Sales', 'Rescue', 'Profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _DashboardPage(
              onGoToProduction: () => setState(() => selectedIndex = 1),
            ),
            const _ProductionPage(),
            const _SalesPage(),
            const _RescuePage(),
            const _ProfilePage(),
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

