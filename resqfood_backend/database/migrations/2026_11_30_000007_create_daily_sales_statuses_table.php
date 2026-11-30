<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('daily_sales_statuses', function (Blueprint $table) {
            $table->id();
            $table->string('production_id', 6);
            $table->date('status_date');
            $table->unsignedInteger('sold_quantity')->default(0);
            $table->unsignedInteger('remaining_quantity')->default(0);
            $table->timestamps();
            $table->foreign('production_id')->references('id')->on('productions')->cascadeOnDelete();
            $table->unique(['production_id', 'status_date']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('daily_sales_statuses');
    }
};
