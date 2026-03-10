<?php

namespace App\Services;

use App\Repositories\PrescriptionRepository;

class PrescriptionService
{
    public function __construct(
        private PrescriptionRepository $prescriptionRepository
    ) {}

    public function getAllPrescriptions()
    {
        return $this->prescriptionRepository->getAllPrescriptions();
    }
}
