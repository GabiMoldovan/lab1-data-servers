<?php

namespace App\Services;

use App\Repositories\AppointmentRepository;

class AppointmentService
{
    public function __construct(
        private AppointmentRepository $appointmentRepository,
    ) {}

    public function getAllAppointments()
    {
        return $this->appointmentRepository->getAllAppointments();
    }
}
