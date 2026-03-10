<?php

namespace App\Services;

use App\Repositories\DoctorRepository;

class DoctorService
{
    public function __construct(
        private DoctorRepository $doctorRepository,
    )
    {}

    public function getAllDoctors()
    {
        return $this->doctorRepository->getAllDoctors();
    }
}
