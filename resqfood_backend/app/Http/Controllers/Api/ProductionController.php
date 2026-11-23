<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Production;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ProductionController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(
            Production::with('product')->latest()->get(),
        );
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'product_id' => ['required', 'exists:production_products,id'],
            'quantity' => ['required', 'integer', 'min:1'],
            'production_date' => ['required', 'date'],
            'production_time' => ['required', 'date_format:H:i'],
        ]);

        $production = new Production($data);
        $production->id = $this->nextProductionId();
        $production->save();

        return response()->json($production->load('product'), 201);
    }

    public function show(Production $production): JsonResponse
    {
        return response()->json($production->load('product'));
    }

    public function update(Request $request, Production $production): JsonResponse
    {
        $data = $request->validate([
            'product_id' => ['sometimes', 'required', 'exists:production_products,id'],
            'quantity' => ['sometimes', 'required', 'integer', 'min:1'],
            'production_date' => ['sometimes', 'required', 'date'],
            'production_time' => ['sometimes', 'required', 'date_format:H:i'],
        ]);

        $production->update($data);

        return response()->json($production->fresh()->load('product'));
    }

    public function destroy(Production $production): JsonResponse
    {
        $production->delete();

        return response()->json(null, 204);
    }

    private function nextProductionId(): string
    {
        $last = Production::query()
            ->where('id', 'like', 'PRO%')
            ->orderByDesc('id')
            ->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;

        return 'PRO' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
