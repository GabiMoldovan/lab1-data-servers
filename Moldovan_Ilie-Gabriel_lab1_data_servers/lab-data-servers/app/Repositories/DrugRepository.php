<?php

namespace App\Repositories;

use App\Models\Drug;

final class DrugRepository
{

    public function getAllDrugs()
    {
        return Drug::all();
    }
}
