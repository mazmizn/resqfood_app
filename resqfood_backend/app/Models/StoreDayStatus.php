<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class StoreDayStatus extends Model
{
    protected $fillable = ['account_id', 'status_date', 'closed_at'];

    protected function casts(): array
    {
        return ['status_date' => 'date:Y-m-d', 'closed_at' => 'datetime'];
    }
}
