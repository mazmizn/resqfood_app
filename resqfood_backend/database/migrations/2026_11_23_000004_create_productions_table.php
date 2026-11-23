<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('productions', function (Blueprint $table) {
            $table->string('id', 6)->primary();
            $table->string('product_id', 6);
            $table->unsignedInteger('quantity');
            $table->date('production_date');
            $table->time('production_time');
            $table->timestamps();

            $table->foreign('product_id')
                ->references('id')
                ->on('production_products')
                ->cascadeOnDelete();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('productions');
    }
};
