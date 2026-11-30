<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProductionProduct;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ProductionProductController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $accountId = $this->accountId($request);
        return response()->json(ProductionProduct::where('account_id', $accountId)->latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'product_name' => ['required', 'string', 'max:255'],
            'description' => ['nullable', 'string'],
            'category' => ['required', 'string', 'max:100'],
            'initial_price' => ['required', 'integer', 'min:0'],
            'image_path' => ['nullable', 'string', 'max:2048'],
        ]);
        $product = new ProductionProduct($data);
        $product->id = $this->nextProductId();
        $product->save();
        return response()->json($product, 201);
    }

    public function show(Request $request, ProductionProduct $productionProduct): JsonResponse
    {
        $this->ensureOwner($request, $productionProduct->account_id);
        return response()->json($productionProduct);
    }

    public function update(Request $request, ProductionProduct $productionProduct): JsonResponse
    {
        $this->ensureOwner($request, $productionProduct->account_id);
        $data = $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'product_name' => ['sometimes', 'required', 'string', 'max:255'],
            'description' => ['sometimes', 'nullable', 'string'],
            'category' => ['sometimes', 'required', 'string', 'max:100'],
            'initial_price' => ['sometimes', 'required', 'integer', 'min:0'],
            'image_path' => ['sometimes', 'nullable', 'string', 'max:2048'],
        ]);
        if ((int) $data['account_id'] !== (int) $productionProduct->account_id) abort(404);
        unset($data['account_id']);
        $productionProduct->update($data);
        return response()->json($productionProduct->fresh());
    }

    public function destroy(Request $request, ProductionProduct $productionProduct): JsonResponse
    {
        $this->ensureOwner($request, $productionProduct->account_id);
        $productionProduct->delete();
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

    private function nextProductId(): string
    {
        $last = ProductionProduct::where('id', 'like', 'PRD%')->orderByDesc('id')->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;
        return 'PRD' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
