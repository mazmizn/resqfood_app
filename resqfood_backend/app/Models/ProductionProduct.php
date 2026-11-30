<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class ProductionProduct extends Model
{
    protected $table = 'production_products';
    public $incrementing = false;
    protected $keyType = 'string';
    protected $fillable = ['account_id', 'product_name', 'description', 'category', 'initial_price', 'image_path'];

    protected function casts(): array
    {
        return ['initial_price' => 'integer'];
    }
}
