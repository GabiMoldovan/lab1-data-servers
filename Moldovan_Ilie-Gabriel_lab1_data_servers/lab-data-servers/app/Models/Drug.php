<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Drug extends Model
{
    protected $table = 'drugs';

    protected $primaryKey = 'id';

    protected $fillable = [
        'name',
        'producer',
    ];

    protected $casts = [
        'name' => 'string',
        'producer' => 'string',
    ];

    public function prescriptions()
    {
        return $this->hasMany(Prescription::class);
    }
}
