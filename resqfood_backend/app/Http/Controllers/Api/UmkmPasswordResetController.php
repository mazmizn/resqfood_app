<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\UmkmAccount;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class UmkmPasswordResetController extends Controller
{
    public function requestOtp(Request $request): JsonResponse
    {
        $data = $request->validate(['phone' => ['required', 'string', 'max:20']]);
        $phone = $this->normalizePhone($data['phone']);

        if (!UmkmAccount::where('phone', $phone)->exists()) {
            return response()->json(['message' => 'Nomor telepon tidak terdaftar.'], 404);
        }

        $otp = (string) random_int(1000, 9999);
        Cache::put($this->otpKey($phone), Hash::make($otp), now()->addMinutes(5));
        $this->sendSms($phone, "Kode OTP ResQFood Anda: {$otp}. Berlaku selama 5 menit.");

        return response()->json(['message' => 'Kode OTP telah dikirim.']);
    }

    public function verifyOtp(Request $request): JsonResponse
    {
        $data = $request->validate([
            'phone' => ['required', 'string', 'max:20'],
            'otp' => ['required', 'digits:4'],
        ]);
        $phone = $this->normalizePhone($data['phone']);
        $storedOtp = Cache::get($this->otpKey($phone));

        if (!$storedOtp || !Hash::check($data['otp'], $storedOtp)) {
            return response()->json(['message' => 'Kode OTP tidak valid atau sudah kedaluwarsa.'], 422);
        }

        $resetToken = bin2hex(random_bytes(32));
        Cache::put($this->tokenKey($phone), hash('sha256', $resetToken), now()->addMinutes(10));
        Cache::forget($this->otpKey($phone));

        return response()->json(['reset_token' => $resetToken]);
    }

    public function resetPassword(Request $request): JsonResponse
    {
        $data = $request->validate([
            'phone' => ['required', 'string', 'max:20'],
            'reset_token' => ['required', 'string'],
            'password' => ['required', 'string', 'min:8', 'confirmed'],
        ]);
        $phone = $this->normalizePhone($data['phone']);
        $storedToken = Cache::get($this->tokenKey($phone));

        if (!$storedToken || !hash_equals($storedToken, hash('sha256', $data['reset_token']))) {
            return response()->json(['message' => 'Token reset tidak valid atau sudah kedaluwarsa.'], 422);
        }

        $account = UmkmAccount::where('phone', $phone)->firstOrFail();
        $account->password = $data['password'];
        $account->save();
        Cache::forget($this->tokenKey($phone));

        return response()->json(['message' => 'Password berhasil diubah.']);
    }

    private function normalizePhone(string $phone): string
    {
        $phone = preg_replace('/[^0-9+]/', '', $phone) ?? '';
        if (str_starts_with($phone, '+62')) return '0' . substr($phone, 3);
        if (str_starts_with($phone, '62')) return '0' . substr($phone, 2);
        return $phone;
    }

    private function otpKey(string $phone): string
    {
        return "umkm_password_otp:{$phone}";
    }

    private function tokenKey(string $phone): string
    {
        return "umkm_password_reset_token:{$phone}";
    }

    private function sendSms(string $phone, string $message): void
    {
        $sid = config('services.twilio.sid');
        $token = config('services.twilio.token');
        $from = config('services.twilio.from');

        if (!$sid || !$token || !$from) {
            Log::warning('OTP SMS provider belum dikonfigurasi.', ['phone' => $phone, 'otp_message' => $message]);
            return;
        }

        $to = '+62' . ltrim($phone, '0');
        Http::withBasicAuth($sid, $token)
            ->asForm()
            ->post("https://api.twilio.com/2010-04-01/Accounts/{$sid}/Messages.json", [
                'From' => $from,
                'To' => $to,
                'Body' => $message,
            ])
            ->throw();
    }
}
