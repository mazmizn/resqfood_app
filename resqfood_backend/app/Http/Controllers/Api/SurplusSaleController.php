<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProductionProduct;
use App\Models\SurplusSale;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class SurplusSaleController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(SurplusSale::with('product')->latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $this->validated($request);
        $product = ProductionProduct::findOrFail($data['product_id']);
        $this->ensureDiscount($data['sale_price'], $product->initial_price);
        $data['normal_price'] = $product->initial_price;

        $sale = new SurplusSale($data);
        $sale->id = $this->nextSaleId();
        $sale->save();

        return response()->json($sale->load('product'), 201);
    }

    public function show(SurplusSale $surplusSale): JsonResponse
    {
        return response()->json($surplusSale->load('product'));
    }

    public function update(Request $request, SurplusSale $surplusSale): JsonResponse
    {
        $data = $this->validated($request, true);
        $productId = $data['product_id'] ?? $surplusSale->product_id;
        $product = ProductionProduct::findOrFail($productId);
        $salePrice = $data['sale_price'] ?? $surplusSale->sale_price;
        $this->ensureDiscount($salePrice, $product->initial_price);
        $data['normal_price'] = $product->initial_price;
        $surplusSale->update($data);

        return response()->json($surplusSale->fresh()->load('product'));
    }

    public function destroy(SurplusSale $surplusSale): JsonResponse
    {
        $surplusSale->delete();
        return response()->json(null, 204);
    }

    private function validated(Request $request, bool $partial = false): array
    {
        $prefix = $partial ? 'sometimes|required' : 'required';
        return $request->validate([
            'product_id' => [$prefix, 'exists:production_products,id'],
            'image_path' => ['sometimes', 'nullable', 'string', 'max:2048'],
            'surplus_quantity' => [$prefix, 'integer', 'min:1'],
            'production_time' => [$prefix, 'date'],
            'pickup_deadline' => [$prefix, 'date', 'after:production_time'],
            'sale_price' => [$prefix, 'integer', 'min:0'],
            'status' => ['sometimes', 'string', 'in:active,sold,expired,donated'],
        ]);
    }

    private function ensureDiscount(int $salePrice, int $normalPrice): void
    {
        $minimum = (int) ceil($normalPrice * 0.85);
        $maximum = (int) floor($normalPrice * 0.90);
        if ($salePrice < $minimum || $salePrice > $maximum) {
            abort(422, "Harga jual harus diskon 10-15% dari harga normal (Rp{$minimum}-Rp{$maximum}).");
        }
    }

    private function nextSaleId(): string
    {
        $last = SurplusSale::query()->where('id', 'like', 'SAL%')->orderByDesc('id')->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;
        return 'SAL' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
