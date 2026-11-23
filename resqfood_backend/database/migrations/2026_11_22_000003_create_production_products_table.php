<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('production_products', function (Blueprint $table) {
            $table->string('id', 6)->primary();
            $table->string('product_name');
            $table->text('description')->nullable();
            $table->string('category');
            $table->unsignedInteger('initial_price');
            $table->string('image_path')->nullable();
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('production_products');
    }
};
