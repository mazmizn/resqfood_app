<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('surplus_sales', function (Blueprint $table) {
            $table->string('id', 6)->primary();
            $table->string('product_id', 6);
            $table->string('image_path')->nullable();
            $table->unsignedInteger('surplus_quantity');
            $table->dateTime('production_time');
            $table->dateTime('pickup_deadline');
            $table->unsignedInteger('normal_price');
            $table->unsignedInteger('sale_price');
            $table->string('status')->default('active');
            $table->timestamps();

            $table->foreign('product_id')
                ->references('id')
                ->on('production_products')
                ->cascadeOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('surplus_sales');
    }
};
