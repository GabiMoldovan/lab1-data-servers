<?php

namespace App\Repositories;

use App\Models\Appointment;

final class AppointmentRepository
{

    public function getAllAppointments()
    {
        return Appointment::all();
    }
}
