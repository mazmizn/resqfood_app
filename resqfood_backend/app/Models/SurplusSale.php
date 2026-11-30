<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class SurplusSale extends Model
{
    protected $table = 'surplus_sales';
    public $incrementing = false;
    protected $keyType = 'string';

    protected $fillable = [
        'account_id',
        'product_id',
        'image_path',
        'surplus_quantity',
        'production_time',
        'pickup_deadline',
        'normal_price',
        'sale_price',
        'status',
    ];

    protected function casts(): array
    {
        return [
            'surplus_quantity' => 'integer',
            'normal_price' => 'integer',
            'sale_price' => 'integer',
            'production_time' => 'datetime:Y-m-d H:i',
            'pickup_deadline' => 'datetime:Y-m-d H:i',
        ];
    }

    public function product(): BelongsTo
    {
        return $this->belongsTo(ProductionProduct::class, 'product_id');
    }
}
