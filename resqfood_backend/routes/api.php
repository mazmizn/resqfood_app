<?php

use App\Http\Controllers\Api\ProductionProductController;
use App\Http\Controllers\Api\ProductionController;
use App\Http\Controllers\Api\SurplusSaleController;
use App\Http\Controllers\Api\DailySalesStatusController;
use App\Http\Controllers\Api\UmkmAccountController;
use App\Http\Controllers\Api\UmkmAuthController;
use App\Http\Controllers\Api\UmkmPasswordResetController;
use App\Http\Controllers\Api\StoreDayStatusController;
use Illuminate\Support\Facades\Route;

Route::apiResource('production-products', ProductionProductController::class);
Route::apiResource('productions', ProductionController::class);
Route::apiResource('surplus-sales', SurplusSaleController::class);
Route::get('daily-sales-statuses', [DailySalesStatusController::class, 'index']);
Route::post('daily-sales-statuses', [DailySalesStatusController::class, 'store']);
Route::put('daily-sales-statuses/{dailySalesStatus}', [DailySalesStatusController::class, 'update']);
Route::post('umkm/register', [UmkmAccountController::class, 'store']);
Route::post('umkm/login', [UmkmAuthController::class, 'login']);
Route::post('umkm/password/request-otp', [UmkmPasswordResetController::class, 'requestOtp']);
Route::post('umkm/password/verify-otp', [UmkmPasswordResetController::class, 'verifyOtp']);
Route::post('umkm/password/reset', [UmkmPasswordResetController::class, 'resetPassword']);
Route::get('store-day-status', [StoreDayStatusController::class, 'show']);
Route::post('store-day-status/close', [StoreDayStatusController::class, 'close']);
