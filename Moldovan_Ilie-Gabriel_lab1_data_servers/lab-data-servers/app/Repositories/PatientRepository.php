<?php

namespace App\Repositories;

use App\Models\Patient;

final class PatientRepository
{

    public function getAllPatients()
    {
        return Patient::all();
    }
}
