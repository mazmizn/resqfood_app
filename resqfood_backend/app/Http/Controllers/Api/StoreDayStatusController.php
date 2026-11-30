<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\StoreDayStatus;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class StoreDayStatusController extends Controller
{
    public function show(Request $request): JsonResponse
    {
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'date' => ['required', 'date'],
        ]);
        $status = StoreDayStatus::where('account_id', $data['account_id'])
            ->whereDate('status_date', $data['date'])->first();
        return response()->json(['closed' => $status?->closed_at !== null, 'status_date' => $data['date']]);
    }

    public function close(Request $request): JsonResponse
    {
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'date' => ['required', 'date'],
        ]);
        $status = StoreDayStatus::updateOrCreate(
            ['account_id' => $data['account_id'], 'status_date' => $data['date']],
            ['closed_at' => now()],
        );
        return response()->json(['closed' => true, 'status_date' => $status->status_date]);
    }
}
