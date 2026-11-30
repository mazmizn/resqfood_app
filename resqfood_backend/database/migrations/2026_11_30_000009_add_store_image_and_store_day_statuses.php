<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('umkm_accounts', function (Blueprint $table) {
            $table->string('store_image_path', 2048)->nullable()->after('store_name');
        });
        Schema::create('store_day_statuses', function (Blueprint $table) {
            $table->id();
            $table->foreignId('account_id')->constrained('umkm_accounts')->cascadeOnDelete();
            $table->date('status_date');
            $table->timestamp('closed_at')->nullable();
            $table->timestamps();
            $table->unique(['account_id', 'status_date']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('store_day_statuses');
        Schema::table('umkm_accounts', function (Blueprint $table) {
            $table->dropColumn('store_image_path');
        });
    }
};
