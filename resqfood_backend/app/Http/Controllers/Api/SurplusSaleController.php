<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProductionProduct;
use App\Models\SurplusSale;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class SurplusSaleController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $accountId = $this->accountId($request);
        return response()->json(SurplusSale::with('product')->where('account_id', $accountId)->latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $this->validated($request);
        $product = $this->productForAccount($data['product_id'], $data['account_id']);
        $this->ensureDiscount($data['sale_price'], $product->initial_price);
        $data['normal_price'] = $product->initial_price;
        $sale = new SurplusSale($data);
        $sale->id = $this->nextSaleId();
        $sale->save();
        return response()->json($sale->load('product'), 201);
    }

    public function show(Request $request, SurplusSale $surplusSale): JsonResponse
    {
        $this->ensureOwner($request, $surplusSale->account_id);
        return response()->json($surplusSale->load('product'));
    }

    public function update(Request $request, SurplusSale $surplusSale): JsonResponse
    {
        $this->ensureOwner($request, $surplusSale->account_id);
        $data = $this->validated($request, true);
        if ((int) $data['account_id'] !== (int) $surplusSale->account_id) abort(404);
        $productId = $data['product_id'] ?? $surplusSale->product_id;
        $product = $this->productForAccount($productId, $surplusSale->account_id);
        $salePrice = $data['sale_price'] ?? $surplusSale->sale_price;
        $this->ensureDiscount($salePrice, $product->initial_price);
        $data['normal_price'] = $product->initial_price;
        unset($data['account_id']);
        $surplusSale->update($data);
        return response()->json($surplusSale->fresh()->load('product'));
    }

    public function destroy(Request $request, SurplusSale $surplusSale): JsonResponse
    {
        $this->ensureOwner($request, $surplusSale->account_id);
        $surplusSale->delete();
        return response()->json(null, 204);
    }

    private function validated(Request $request, bool $partial = false): array
    {
        $prefix = $partial ? 'sometimes|required' : 'required';
        return $request->validate([
            'account_id' => ['required', 'integer', 'exists:umkm_accounts,id'],
            'product_id' => [$prefix, 'exists:production_products,id'],
            'image_path' => ['sometimes', 'nullable', 'string', 'max:2048'],
            'surplus_quantity' => [$prefix, 'integer', 'min:1'],
            'production_time' => [$prefix, 'date'],
            'pickup_deadline' => [$prefix, 'date', 'after:production_time'],
            'sale_price' => [$prefix, 'integer', 'min:0'],
            'status' => ['sometimes', 'string', 'in:active,sold,expired,donated'],
        ]);
    }

    private function accountId(Request $request): int
    {
        return (int) $request->validate(['account_id' => ['required', 'integer', 'exists:umkm_accounts,id']])['account_id'];
    }

    private function ensureOwner(Request $request, ?int $ownerId): void
    {
        abort_unless($this->accountId($request) === (int) $ownerId, 404);
    }

    private function productForAccount(string $productId, int $accountId): ProductionProduct
    {
        return ProductionProduct::where('id', $productId)->where('account_id', $accountId)->firstOrFail();
    }

    private function ensureDiscount(int $salePrice, int $normalPrice): void
    {
        $expectedPrice = (int) round($normalPrice * 0.90);
        if ($salePrice !== $expectedPrice) abort(422, "Harga jual harus diskon tepat 10% dari harga normal (Rp{$expectedPrice}).");
    }

    private function nextSaleId(): string
    {
        $last = SurplusSale::where('id', 'like', 'SAL%')->orderByDesc('id')->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;
        return 'SAL' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
