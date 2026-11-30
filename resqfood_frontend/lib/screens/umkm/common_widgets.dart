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
  final VoidCallback? onPressed;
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

Future<void> _pickDate(BuildContext context, TextEditingController controller, {VoidCallback? onPicked}) async {
  final picked = await showDatePicker(
    context: context,
    initialDate: DateTime.tryParse(controller.text) ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );
  if (picked == null) return;
  controller.text = '${picked.year.toString().padLeft(4, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}';
  onPicked?.call();
}

Future<void> _pickTime(BuildContext context, TextEditingController controller, {VoidCallback? onPicked}) async {
  final picked = await showTimePicker(context: context, initialTime: TimeOfDay.now());
  if (picked == null) return;
  controller.text = '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
  onPicked?.call();
}

Future<void> _pickDateTime(BuildContext context, TextEditingController controller, {VoidCallback? onPicked}) async {
  final date = await showDatePicker(
    context: context,
    initialDate: DateTime.tryParse(controller.text.replaceFirst(' ', 'T')) ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );
  if (date == null || !context.mounted) return;
  final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
  if (time == null) return;
  controller.text = '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';
  onPicked?.call();
}

class _PhotoPickerBox extends StatelessWidget {
  const _PhotoPickerBox({required this.onTap, this.selectedPath, this.existingPath, this.height = 300, this.enabled = true});

  final VoidCallback onTap;
  final String? selectedPath;
  final String? existingPath;
  final double height;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final path = selectedPath ?? existingPath;
    final hasImage = path != null && path.trim().isNotEmpty;
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
        child: hasImage
            ? (path!.startsWith('http://') || path.startsWith('https://')
                ? Image.network(path, width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _uploadPlaceholder())
                : Image.file(File(path), width: double.infinity, fit: BoxFit.cover, errorBuilder: (_, __, ___) => _uploadPlaceholder()))
            : _uploadPlaceholder(),
      ),
    );
  }

  Widget _uploadPlaceholder() => Center(
        child: FilledButton.icon(
          onPressed: enabled ? onTap : null,
          icon: const Icon(Icons.file_upload_outlined, size: 18),
          label: const Text('Unggah Gambar'),
          style: FilledButton.styleFrom(backgroundColor: AppColors.pdfText, shape: const StadiumBorder()),
        ),
      );
}
