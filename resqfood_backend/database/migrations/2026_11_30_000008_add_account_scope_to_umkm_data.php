<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        foreach (['production_products', 'productions', 'surplus_sales', 'daily_sales_statuses'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) use ($tableName) {
                $table->foreignId('account_id')
                    ->nullable()
                    ->after('id')
                    ->constrained('umkm_accounts')
                    ->nullOnDelete();
                $table->index(['account_id']);
            });
        }
    }

    public function down(): void
    {
        foreach (['production_products', 'productions', 'surplus_sales', 'daily_sales_statuses'] as $tableName) {
            Schema::table($tableName, function (Blueprint $table) use ($tableName) {
                $table->dropForeign(['account_id']);
                $table->dropIndex([$tableName . '_account_id_index']);
                $table->dropColumn('account_id');
            });
        }
    }
};
