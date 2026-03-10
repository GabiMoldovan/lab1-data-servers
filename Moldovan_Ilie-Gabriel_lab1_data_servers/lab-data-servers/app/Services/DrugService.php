<?php

namespace App\Services;

use App\Repositories\DrugRepository;

class DrugService
{
    public function __construct(
        private DrugRepository $drugRepository,
    )
    {}

    public function getAllDrugs()
    {
        return $this->drugRepository->getAllDrugs();
    }
}
