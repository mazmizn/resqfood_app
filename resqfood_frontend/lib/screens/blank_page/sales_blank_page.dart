part of '../umkm_home_screen.dart';

class _SalesBlankPage extends StatelessWidget {
  const _SalesBlankPage({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo2.png', height: 200),
            const SizedBox(height: 20),
            const Text(
              'Belum ada penjualan yang Anda buat saat ini.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.pdfMuted, fontSize: 16),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 200,
              height: 50,
              child: FilledButton.icon(
                onPressed: onCreate,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Buat Penjualan'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.pdfText,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)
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
