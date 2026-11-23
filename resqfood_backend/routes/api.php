<?php

use App\Http\Controllers\Api\ProductionProductController;
use App\Http\Controllers\Api\ProductionController;
use App\Http\Controllers\Api\SurplusSaleController;
use Illuminate\Support\Facades\Route;

Route::apiResource('production-products', ProductionProductController::class);
Route::apiResource('productions', ProductionController::class);
Route::apiResource('surplus-sales', SurplusSaleController::class);
