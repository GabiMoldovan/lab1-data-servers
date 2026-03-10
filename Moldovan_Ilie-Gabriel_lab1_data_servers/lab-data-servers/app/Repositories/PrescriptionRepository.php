<?php

namespace App\Repositories;

use App\Models\Prescription;

final class PrescriptionRepository
{

    public function getAllPrescriptions()
    {
        return Prescription::all();
    }
}
