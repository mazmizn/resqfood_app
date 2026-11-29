part of '../umkm_home_screen.dart';

class _AuthHeader extends StatelessWidget {
  const _AuthHeader({required this.title, required this.subtitle, this.imageHeight = 180});
  final String title;
  final String subtitle;
  final double imageHeight;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Image.asset(
        'assets/images/logo3.png', 
        height: imageHeight
      ), const SizedBox(height: 8), Text(title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600)), const SizedBox(height: 4), Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.pdfMuted))]);
}

class _PdfLabel extends StatelessWidget {
  const _PdfLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: TextStyle(
      fontSize: 13
    )
  );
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
        shape: const StadiumBorder(),
      ),
      child: Text(label),
    ),
  );
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}