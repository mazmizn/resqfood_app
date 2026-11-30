<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class UmkmAccount extends Model
{
    protected $table = 'umkm_accounts';

    protected $fillable = [
        'full_name', 'phone', 'password', 'store_name', 'store_image_path', 'description',
        'address', 'food_category', 'operational_hours', 'status',
    ];

    protected $hidden = ['password'];

    protected function casts(): array
    {
        return ['password' => 'hashed'];
    }
}
