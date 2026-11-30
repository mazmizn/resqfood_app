<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Production extends Model
{
    protected $table = 'productions';
    public $incrementing = false;
    protected $keyType = 'string';

    protected $fillable = [
        'account_id',
        'product_id',
        'quantity',
        'production_date',
        'production_time',
    ];

    protected function casts(): array
    {
        return [
            'quantity' => 'integer',
            'production_date' => 'date:Y-m-d',
        ];
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(ProductionProduct::class, 'product_id');
    }
}
