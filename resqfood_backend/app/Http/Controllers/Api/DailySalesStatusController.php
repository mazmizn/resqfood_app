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
        $date = $request->query('date', now()->toDateString());

        return response()->json(
            DailySalesStatus::with('production.product')
                ->whereDate('status_date', $date)
                ->latest()
                ->get(),
        );
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'production_id' => ['required', 'exists:productions,id'],
            'status_date' => ['required', 'date'],
            'sold_quantity' => ['required', 'integer', 'min:0'],
            'remaining_quantity' => ['required', 'integer', 'min:0'],
        ]);

        $production = Production::findOrFail($data['production_id']);
        if ($data['sold_quantity'] + $data['remaining_quantity'] > $production->quantity) {
            return response()->json(['message' => 'Jumlah terjual dan tersisa tidak boleh melebihi jumlah produksi.'], 422);
        }

        $status = DailySalesStatus::updateOrCreate(
            ['production_id' => $data['production_id'], 'status_date' => $data['status_date']],
            ['sold_quantity' => $data['sold_quantity'], 'remaining_quantity' => $data['remaining_quantity']],
        );

        return response()->json($status->load('production.product'), 201);
    }

    public function update(Request $request, DailySalesStatus $dailySalesStatus): JsonResponse
    {
        $data = $request->validate([
            'sold_quantity' => ['required', 'integer', 'min:0'],
            'remaining_quantity' => ['required', 'integer', 'min:0'],
        ]);

        if ($data['sold_quantity'] + $data['remaining_quantity'] > $dailySalesStatus->production->quantity) {
            return response()->json(['message' => 'Jumlah terjual dan tersisa tidak boleh melebihi jumlah produksi.'], 422);
        }

        $dailySalesStatus->update($data);

        return response()->json($dailySalesStatus->fresh()->load('production.product'));
    }
}
