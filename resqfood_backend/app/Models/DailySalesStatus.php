<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class DailySalesStatus extends Model
{
    protected $table = 'daily_sales_statuses';

    protected $fillable = ['account_id', 'production_id', 'status_date', 'sold_quantity', 'remaining_quantity'];

    protected function casts(): array
    {
        return [
            'status_date' => 'date:Y-m-d',
            'sold_quantity' => 'integer',
            'remaining_quantity' => 'integer',
        ];
    }

    public function production(): BelongsTo
    {
        return $this->belongsTo(Production::class, 'production_id');
    }
}
