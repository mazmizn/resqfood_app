<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Production;
use App\Models\ProductionProduct;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ProductionController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $accountId = $this->accountId($request);
        return response()->json(Production::with('product')->where('account_id', $accountId)->latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'product_id' => ['required', 'exists:production_products,id'],
            'quantity' => ['required', 'integer', 'min:1'],
            'production_date' => ['required', 'date'],
            'production_time' => ['required', 'date_format:H:i'],
        ]);
        $this->ensureProductOwner($data['product_id'], $data['account_id']);
        $production = new Production($data);
        $production->id = $this->nextProductionId();
        $production->save();
        return response()->json($production->load('product'), 201);
    }

    public function show(Request $request, Production $production): JsonResponse
    {
        $this->ensureOwner($request, $production->account_id);
        return response()->json($production->load('product'));
    }

    public function update(Request $request, Production $production): JsonResponse
    {
        $this->ensureOwner($request, $production->account_id);
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'product_id' => ['sometimes', 'required', 'exists:production_products,id'],
            'quantity' => ['sometimes', 'required', 'integer', 'min:1'],
            'production_date' => ['sometimes', 'required', 'date'],
            'production_time' => ['sometimes', 'required', 'date_format:H:i'],
        ]);
        if ((int) $data['account_id'] !== (int) $production->account_id) abort(404);
        if (isset($data['product_id'])) $this->ensureProductOwner($data['product_id'], $production->account_id);
        unset($data['account_id']);
        $production->update($data);
        return response()->json($production->fresh()->load('product'));
    }

    public function destroy(Request $request, Production $production): JsonResponse
    {
        $this->ensureOwner($request, $production->account_id);
        $production->delete();
        return response()->json(null, 204);
    }

    private function accountId(Request $request): int
    {
        return (int) $request->validate(['account_id' => ['required', 'integer', 'exists:umkm_accounts,id']])['account_id'];
    }

    private function ensureOwner(Request $request, ?int $ownerId): void
    {
        abort_unless($this->accountId($request) === (int) $ownerId, 404);
    }

    private function ensureProductOwner(string $productId, int $accountId): void
    {
        abort_unless(ProductionProduct::where('id', $productId)->where('account_id', $accountId)->exists(), 404);
    }

    private function nextProductionId(): string
    {
        $last = Production::where('id', 'like', 'PRO%')->orderByDesc('id')->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;
        return 'PRO' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
