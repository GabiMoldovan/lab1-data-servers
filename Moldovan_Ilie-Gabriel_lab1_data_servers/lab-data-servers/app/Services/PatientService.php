<?php

namespace App\Services;

use App\Repositories\PatientRepository;

class PatientService
{
    public function __construct(
        private PatientRepository $patientRepository
    )
    {}

    public function getAllPatients()
    {
        return $this->patientRepository->getAllPatients();
    }
}
