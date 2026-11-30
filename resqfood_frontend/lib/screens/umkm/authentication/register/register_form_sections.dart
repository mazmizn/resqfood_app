part of '../../../umkm_home_screen.dart';

extension _RegisterFormSections on _RegisterScreenState {
  Widget _buildPersonalIdentity() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.text('personal_identity'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(l10n.text('personal_identity_subtitle'), style: const TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 24),
        _registerField(l10n.text('full_name'), 'John Grisham', fullNameController),
        _registerField(l10n.text('phone_number'), '0812 3456 7890', phoneController, keyboardType: TextInputType.phone),
        _registerField(l10n.text('password'), l10n.text('enter_password'), passwordController, obscureText: !showPassword, suffixIcon: IconButton(onPressed: () => setState(() => showPassword = !showPassword), icon: Icon(showPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined))),
        _registerField(l10n.text('confirm_password'), l10n.text('enter_password'), confirmPasswordController, obscureText: !showConfirmPassword, suffixIcon: IconButton(onPressed: () => setState(() => showConfirmPassword = !showConfirmPassword), icon: Icon(showConfirmPassword ? Icons.visibility_off_outlined : Icons.visibility_outlined))),
      ],
    );
  }

  Widget _buildStoreInformation() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.text('store_information'), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Text(l10n.text('store_information_subtitle'), style: const TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 24),
        _registerField(l10n.text('store_name'), 'Toko ResQFood', storeNameController),
        _PdfLabel('Foto Toko'),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: _pickStoreImage,
          child: Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.pdfBorder)),
            clipBehavior: Clip.antiAlias,
            child: storeImage == null
                ? const Center(child: Text('Unggah Foto Toko'))
                : Image.file(File(storeImage!.path), fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 16),
        _registerField(l10n.text('description'), 'Tell us briefly about your store...', descriptionController, maxLines: 3),
        _registerField(l10n.text('business_address'), 'Jl. Pajajaran No. 10', addressController),
        _PdfLabel(l10n.text('food_category')),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          initialValue: foodCategory.isEmpty ? null : foodCategory,
          hint: Text(l10n.text('select_food_category')),
          items: const [
            DropdownMenuItem(value: 'Bakery & Pastry', child: Text('Bakery & Pastry')),
            DropdownMenuItem(value: 'Restaurant', child: Text('Restaurant')),
            DropdownMenuItem(value: 'Beverage', child: Text('Beverage')),
          ],
          onChanged: (value) => setState(() => foodCategory = value ?? ''),
        ),
        const SizedBox(height: 16),
        _PdfLabel(l10n.text('operational_hours')),
        const SizedBox(height: 8),
        TextFormField(
          readOnly: true,
          controller: operationalHoursController,
          onTap: () async {
            final picked = await showTimePicker(context: context, initialTime: const TimeOfDay(hour: 9, minute: 0));
            if (picked != null && mounted) {
              setState(() {
                operationalHours = picked.format(context);
                operationalHoursController.text = operationalHours;
              });
            }
          },
          decoration: const InputDecoration(hintText: '09:00 - 20:00', suffixIcon: Icon(Icons.access_time_outlined)),
        ),
      ],
    );
  }

  Widget _registerField(String label, String hint, TextEditingController controller, {TextInputType? keyboardType, bool obscureText = false, int maxLines = 1, Widget? suffixIcon}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _PdfLabel(label),
          const SizedBox(height: 8),
          TextField(controller: controller, keyboardType: keyboardType, obscureText: obscureText, maxLines: obscureText ? 1 : maxLines, decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon)),
        ],
      ),
    );
  }
}
