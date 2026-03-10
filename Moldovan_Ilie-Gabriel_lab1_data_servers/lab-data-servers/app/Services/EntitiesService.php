<?php

namespace App\Services;

use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Schema;

class EntitiesService
{
    // EntitiesService orchestrates these services
    public function __construct(
        private AppointmentService $appointmentService,
        private DoctorService $doctorService,
        private DrugService $drugService,
        private PatientService $patientService,
        private PrescriptionService $prescriptionService
    ) {}

    public function getAll($entityType): Collection
    {
        if (! Schema::hasTable($entityType)) {
            return new Collection;
        }

        return match ($entityType) {
            'appointments' => $this->appointmentService->getAllAppointments(),
            'doctors' => $this->doctorService->getAllDoctors(),
            'drugs' => $this->drugService->getAllDrugs(),
            'patients' => $this->patientService->getAllPatients(),
            'prescriptions' => $this->prescriptionService->getAllPrescriptions(),
            default => new Collection,
        };
    }
}
