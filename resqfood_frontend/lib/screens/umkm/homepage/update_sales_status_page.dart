part of '../../umkm_home_screen.dart';

class _DailySalesStatusPage extends StatefulWidget {
  const _DailySalesStatusPage({required this.statusDate});

  final String statusDate;

  @override
  State<_DailySalesStatusPage> createState() => _DailySalesStatusPageState();
}

class _DailySalesStatusPageState extends State<_DailySalesStatusPage> {
  final productionApi = ProductionApi();
  final statusApi = DailySalesStatusApi();
  List<ProductionPlan> productions = [];
  List<DailySalesStatus> statuses = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final result = await Future.wait([
        productionApi.index(),
        statusApi.index(widget.statusDate),
      ]);
      if (!mounted) return;
      setState(() {
        productions = (result[0] as List<ProductionPlan>)
            .where((item) => item.productionDate == widget.statusDate)
            .toList();
        statuses = result[1] as List<DailySalesStatus>;
        loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => loading = false);
    }
  }

  DailySalesStatus? _statusFor(String productionId) {
    return statuses.where((item) => item.productionId == productionId).firstOrNull;
  }

  Future<void> _openProduction(ProductionPlan production) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => _DailySalesStatusFormPage(
          production: production,
          statusDate: widget.statusDate,
          existingStatus: _statusFor(production.id),
          api: statusApi,
        ),
      ),
    );
    if (changed == true) _load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(
        backgroundColor: AppColors.pdfBackground,
        elevation: 0,
        title: const Text('Perbarui Status Penjualan'),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : productions.isEmpty
              ? const Center(child: Text('Belum ada record produksi hari ini.'))
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(15, 8, 15, 30),
                  itemCount: productions.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (_, index) {
                    final production = productions[index];
                    final status = _statusFor(production.id);
                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => _openProduction(production),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: Color(0xFFFFEEE8),
                              child: Icon(Icons.inventory_2_outlined, color: AppColors.pdfOrange),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(production.productName, style: const TextStyle(fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text('${production.quantity} pcs diproduksi', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
                                ],
                              ),
                            ),
                            Text(status == null ? 'Belum diisi' : '${status.soldQuantity} terjual', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

class _DailySalesStatusFormPage extends StatefulWidget {
  const _DailySalesStatusFormPage({required this.production, required this.statusDate, required this.existingStatus, required this.api});

  final ProductionPlan production;
  final String statusDate;
  final DailySalesStatus? existingStatus;
  final DailySalesStatusApi api;

  @override
  State<_DailySalesStatusFormPage> createState() => _DailySalesStatusFormPageState();
}

class _DailySalesStatusFormPageState extends State<_DailySalesStatusFormPage> {
  late final soldController = TextEditingController(text: (widget.existingStatus?.soldQuantity ?? 0).toString());
  bool saving = false;

  @override
  void dispose() {
    soldController.dispose();
    super.dispose();
  }

  int get soldQuantity => int.tryParse(soldController.text.trim()) ?? 0;
  int get remainingQuantity => widget.production.quantity - soldQuantity;
  bool get formValid => soldQuantity >= 0 && soldQuantity <= widget.production.quantity;

  Future<void> _save() async {
    if (!formValid) {
      _message(context, 'Jumlah terjual tidak boleh melebihi jumlah produksi');
      return;
    }
    setState(() => saving = true);
    try {
      await widget.api.save(
        id: widget.existingStatus?.id,
        productionId: widget.production.id,
        statusDate: widget.statusDate,
        soldQuantity: soldQuantity,
        remainingQuantity: remainingQuantity,
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) _message(context, 'Gagal memperbarui status penjualan');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return _ProductionFormPage(
      button: saving ? 'Memproses...' : formValid ? 'Simpan Status Penjualan' : 'Silakan Lengkapi Form',
      onSubmit: _save,
      enabled: !saving && formValid,
      children: [
        Text(widget.production.productName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text('Total produksi: ${widget.production.quantity} pcs', style: const TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 20),
        _WorkflowInput(label: 'Jumlah Terjual', hint: '0', suffix: 'pcs', controller: soldController, enabled: !saving, onChanged: (_) => setState(() {})),
        Container(
          margin: const EdgeInsets.only(top: 4),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFFE4FAF1), borderRadius: BorderRadius.circular(14)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Jumlah Tersisa'),
              Text('${remainingQuantity < 0 ? 0 : remainingQuantity} pcs', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ],
    );
  }
}
