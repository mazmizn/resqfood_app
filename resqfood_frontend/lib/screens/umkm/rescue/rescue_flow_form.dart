part of '../../umkm_home_screen.dart';

class _StartRescuePage extends StatefulWidget {
  const _StartRescuePage();

  @override
  State<_StartRescuePage> createState() => _StartRescuePageState();
}

class _StartRescuePageState extends State<_StartRescuePage> {
  String product = 'Choco Croissant';
  String pickup = 'select_pickup_method';
  final quantity = TextEditingController(text: '5');
  final notes = TextEditingController();

  @override
  void dispose() {
    quantity.dispose();
    notes.dispose();
    super.dispose();
  }

  void _findCommunity() {
    if (pickup == context.l10n.text('select_pickup_method')) {
      _message(context, 'Pilih pickup method terlebih dahulu');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const _SearchingCommunitiesPage()),
    );
  }

  @override
  Widget build(BuildContext context) => _ProductionFormPage(
    button: context.l10n.text('find_community'),
    onSubmit: _findCommunity,
    children: [
      _WorkflowDropdown(
        label: context.l10n.text('product_name'),
        value: product,
        values: const ['Choco Croissant', 'Raspberry Danish'],
        onChanged: (value) => setState(() => product = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('production_quantity'),
        hint: '5',
        suffix: 'pcs',
        controller: quantity,
      ),
      _WorkflowDropdown(
        label: context.l10n.text('pickup_method'),
        value: pickup == 'select_pickup_method'
            ? context.l10n.text('select_pickup_method')
            : pickup,
        values: [
          context.l10n.text('select_pickup_method'),
          context.l10n.text('self_pickup'),
          context.l10n.text('community_pickup'),
        ],
        onChanged: (value) => setState(() => pickup = value),
      ),
      _WorkflowInput(
        label: context.l10n.text('pickup_deadline'),
        hint: '10:00 am',
        icon: Icons.schedule_outlined,
      ),
      _WorkflowInput(
        label: context.l10n.text('notes_optional'),
        hint: context.l10n.text('add_notes'),
        maxLines: 3,
        controller: notes,
      ),
    ],
  );
}

