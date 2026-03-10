<?php

namespace App\Repositories;

use Illuminate\Support\Facades\DB;

final class TasksRepository
{
    public function getAllProceduresThatUserCanUse()
    {
        return DB::table('usable_procedures_by_user')->get();
    }

    public function getPercentileCode()
    {
        $result = DB::select("
        SELECT text
        FROM all_source
        WHERE owner = 'ILIE_MOLDOVAN_BD'
        AND name = 'SELECT_CENTRAL_PERCENTILE'
        AND type = 'PROCEDURE'
        ORDER BY line
    ");
        return $result;
    }
}
