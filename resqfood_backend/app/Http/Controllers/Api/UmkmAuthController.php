<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\UmkmAccount;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class UmkmAuthController extends Controller
{
    public function login(Request $request): JsonResponse
    {
        $data = $request->validate([
            'phone' => ['required', 'string', 'max:20'],
            'password' => ['required', 'string'],
        ]);

        $account = UmkmAccount::where('phone', $data['phone'])->first();

        if ($account === null || !Hash::check($data['password'], $account->password)) {
            return response()->json([
                'message' => 'Nomor telepon atau kata sandi tidak sesuai.',
            ], 401);
        }

        return response()->json([
            'message' => 'Login berhasil.',
            'data' => $account,
        ]);
    }
}
