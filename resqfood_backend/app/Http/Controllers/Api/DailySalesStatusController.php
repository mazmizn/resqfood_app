<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\DailySalesStatus;
use App\Models\Production;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class DailySalesStatusController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $accountId = $this->accountId($request);
        $date = $request->query('date', now()->toDateString());
        return response()->json(DailySalesStatus::with('production.product')->where('account_id', $accountId)->whereDate('status_date', $date)->latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'production_id' => ['required', 'exists:productions,id'],
            'status_date' => ['required', 'date'],
            'sold_quantity' => ['required', 'integer', 'min:0'],
            'remaining_quantity' => ['required', 'integer', 'min:0'],
        ]);
        $production = Production::where('id', $data['production_id'])->where('account_id', $data['account_id'])->firstOrFail();
        $this->validateQuantities($data, $production->quantity);
        $status = DailySalesStatus::updateOrCreate(
            ['account_id' => $data['account_id'], 'production_id' => $data['production_id'], 'status_date' => $data['status_date']],
            ['sold_quantity' => $data['sold_quantity'], 'remaining_quantity' => $data['remaining_quantity']],
        );
        return response()->json($status->load('production.product'), 201);
    }

    public function update(Request $request, DailySalesStatus $dailySalesStatus): JsonResponse
    {
        $accountId = $this->accountId($request);
        abort_unless((int) $dailySalesStatus->account_id === $accountId, 404);
        $data = $request->validate([
            'sold_quantity' => ['required', 'integer', 'min:0'],
            'remaining_quantity' => ['required', 'integer', 'min:0'],
        ]);
        $this->validateQuantities($data, $dailySalesStatus->production->quantity);
        $dailySalesStatus->update($data);
        return response()->json($dailySalesStatus->fresh()->load('production.product'));
    }

    private function accountId(Request $request): int
    {
        return (int) $request->validate(['account_id' => ['required', 'integer', 'exists:umkm_accounts,id']])['account_id'];
    }

    private function validateQuantities(array $data, int $productionQuantity): void
    {
        if ($data['sold_quantity'] + $data['remaining_quantity'] > $productionQuantity) {
            abort(422, 'Jumlah terjual dan tersisa tidak boleh melebihi jumlah produksi.');
        }
    }
}
