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
  bool storeClosed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final result = await Future.wait([productionApi.index(), statusApi.index(widget.statusDate), StoreDayStatus.isClosed(widget.statusDate)]);
      if (!mounted) return;
      setState(() {
        productions = (result[0] as List<ProductionPlan>).where((item) => item.productionDate == widget.statusDate).toList();
        statuses = result[1] as List<DailySalesStatus>;
        storeClosed = result[2] as bool;
        loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => loading = false);
    }
  }

  DailySalesStatus? _statusFor(String id) => statuses.where((item) => item.productionId == id).firstOrNull;

  Future<void> _openProduction(ProductionPlan production) async {
    final changed = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => _DailySalesStatusFormPage(production: production, statusDate: widget.statusDate, existingStatus: _statusFor(production.id), api: statusApi, storeClosed: storeClosed)));
    if (changed == true) _load();
  }

  Future<void> _closeStore() async {
    await StoreDayStatus.close(widget.statusDate);
    if (!mounted) return;
    setState(() => storeClosed = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pdfBackground,
      appBar: AppBar(backgroundColor: AppColors.pdfBackground, elevation: 0, title: const Text('Perbarui Status Penjualan')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Expanded(
                  child: productions.isEmpty
                      ? const Center(child: Text('Belum ada record produksi hari ini.'))
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(15, 8, 15, 20),
                          itemCount: productions.length,
                          separatorBuilder: (_, _) => const SizedBox(height: 10),
                          itemBuilder: (_, index) {
                            final production = productions[index];
                            final status = _statusFor(production.id);
                            return InkWell(
                              borderRadius: BorderRadius.circular(18),
                              onTap: storeClosed ? null : () => _openProduction(production),
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
                                child: Row(children: [
                                  _productImage(production.imagePath, size: 105),
                                  const SizedBox(width: 12),
                                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                    Text(production.productName, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 6),
                                    Text('${production.quantity} pcs diproduksi', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
                                    const SizedBox(height: 3),
                                    Text('${status?.soldQuantity ?? 0} pcs terjual', style: const TextStyle(color: AppColors.pdfMuted, fontSize: 12)),
                                  ])),
                                  const Icon(Icons.chevron_right),
                                ]),
                              ),
                            );
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: _ProductionActionButton(label: storeClosed ? 'Toko Tutup' : 'Tandai Toko Sebagai Tutup', onPressed: storeClosed ? null : _closeStore),
                ),
              ],
            ),
    );
  }
}

class _DailySalesStatusFormPage extends StatefulWidget {
  const _DailySalesStatusFormPage({required this.production, required this.statusDate, required this.existingStatus, required this.api, required this.storeClosed});
  final ProductionPlan production;
  final String statusDate;
  final DailySalesStatus? existingStatus;
  final DailySalesStatusApi api;
  final bool storeClosed;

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
      await widget.api.save(id: widget.existingStatus?.id, productionId: widget.production.id, statusDate: widget.statusDate, soldQuantity: soldQuantity, remainingQuantity: remainingQuantity);
      if (mounted) Navigator.of(context).pop(true);
    } catch (_) {
      if (mounted) _message(context, 'Gagal memperbarui status penjualan');
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final disabled = saving || widget.storeClosed;
    return _ProductionFormPage(
      button: widget.storeClosed ? 'Toko Tutup' : saving ? 'Memproses...' : formValid ? 'Perbarui Status Penjualan' : 'Silakan Lengkapi Form',
      onSubmit: _save,
      enabled: !disabled && formValid,
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: const Color(0xFFE4FAF1), borderRadius: BorderRadius.circular(14)),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Jumlah Tersisa'), Text('${remainingQuantity < 0 ? 0 : remainingQuantity} pcs', style: const TextStyle(fontWeight: FontWeight.bold))]),
        ),
        const SizedBox(height: 16),
        Center(child: _productImage(widget.production.imagePath, size: 300)),
        const SizedBox(height: 18),
        Text(widget.production.productName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 6),
        Text('Total produksi: ${widget.production.quantity} pcs', style: const TextStyle(color: AppColors.pdfMuted)),
        const SizedBox(height: 20),
        _WorkflowInput(label: 'Jumlah Terjual', hint: '0', suffix: 'pcs', controller: soldController, enabled: !disabled, onChanged: (_) => setState(() {})),
      ],
    );
  }
}
