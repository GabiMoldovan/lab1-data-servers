<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Prescription extends Model
{
    protected $table = 'prescriptions';

    protected $primaryKey = 'id';

    protected $fillable = [
        'doctor_id',
        'patient_id',
        'appointment_id',
        'drug_id',
        'dosage',
    ];

    protected $casts = [
        'doctor_id' => 'integer',
        'patient_id' => 'integer',
        'appointment_id' => 'integer',
        'drug_id' => 'integer',
        'dosage' => 'integer',
    ];

    public function doctor()
    {
        return $this->belongsTo(Doctor::class);
    }

    public function patient()
    {
        return $this->belongsTo(Patient::class);
    }

    public function appointment()
    {
        return $this->belongsTo(Appointment::class);
    }

    public function drug()
    {
        return $this->belongsTo(Drug::class);
    }
}
