<?php

namespace App\Repositories;

use App\Models\Doctor;

final class DoctorRepository
{

    public function getAllDoctors()
    {
        return Doctor::all();
    }
}
