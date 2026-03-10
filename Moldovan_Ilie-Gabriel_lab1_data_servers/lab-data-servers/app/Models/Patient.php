<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Patient extends Model
{
    protected $table = 'patients';

    protected $primaryKey = 'id';

    protected $fillable = [
        'first_name',
        'last_name',
        'born_date',
        'phone_number',
    ];

    protected $casts = [
        'first_name' => 'string',
        'last_name' => 'string',
        'born_date' => 'date',
        'phone_number' => 'string',
    ];

    public function appointments()
    {
        return $this->hasMany(Appointment::class);
    }

    public function prescriptions()
    {
        return $this->hasMany(Prescription::class);
    }
}
