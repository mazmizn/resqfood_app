<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\UmkmAccount;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class UmkmAccountController extends Controller
{
    public function store(Request $request): JsonResponse
    {
        $data = $request->validate([
            'full_name' => ['required', 'string', 'max:255'],
            'phone' => ['required', 'string', 'max:20', 'unique:umkm_accounts,phone'],
            'password' => ['required', 'string', 'min:8'],
            'store_name' => ['required', 'string', 'max:255'],
            'store_image_path' => ['nullable', 'string', 'max:2048'],
            'description' => ['required', 'string'],
            'address' => ['required', 'string'],
            'food_category' => ['required', 'string', 'max:100'],
            'operational_hours' => ['required', 'string', 'max:100'],
        ]);

        $account = UmkmAccount::create($data);

        return response()->json([
            'message' => 'Pendaftaran UMKM berhasil dan menunggu verifikasi.',
            'data' => $account,
        ], 201);
    }
}
