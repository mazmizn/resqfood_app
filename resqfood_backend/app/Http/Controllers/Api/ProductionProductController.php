<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\ProductionProduct;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class ProductionProductController extends Controller
{
    public function index(): JsonResponse
    {
        return response()->json(ProductionProduct::latest()->get());
    }

    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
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

    public function show(ProductionProduct $productionProduct): JsonResponse
    {
        return response()->json($productionProduct);
    }

    public function update(Request $request, ProductionProduct $productionProduct): JsonResponse
    {
        $data = $request->validate([
            'product_name' => ['sometimes', 'required', 'string', 'max:255'],
            'description' => ['sometimes', 'nullable', 'string'],
            'category' => ['sometimes', 'required', 'string', 'max:100'],
            'initial_price' => ['sometimes', 'required', 'integer', 'min:0'],
            'image_path' => ['sometimes', 'nullable', 'string', 'max:2048'],
        ]);
        $productionProduct->update($data);
        return response()->json($productionProduct->fresh());
    }

    public function destroy(ProductionProduct $productionProduct): JsonResponse
    {
        $productionProduct->delete();
        return response()->json(null, 204);
    }

    private function nextProductId(): string
    {
        $last = ProductionProduct::query()->where('id', 'like', 'PRD%')
            ->orderByDesc('id')->value('id');
        $next = $last ? ((int) substr($last, 3)) + 1 : 1;
        return 'PRD' . str_pad((string) $next, 3, '0', STR_PAD_LEFT);
    }
}
