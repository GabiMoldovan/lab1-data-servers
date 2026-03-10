<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Doctor extends Model
{
    protected $table = 'doctors';

    protected $primaryKey = 'id';

    protected $fillable = [
        'first_name',
        'last_name',
        'specialization',
        'phone_number',
    ];

    protected $casts = [
        'first_name' => 'string',
        'last_name' => 'string',
        'specialization' => 'string',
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
