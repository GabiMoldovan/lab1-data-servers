<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Procedure extends Model
{
    protected $table = 'usable_procedures_by_user';

    protected $primaryKey = 'id';

    protected $fillable = [
        'schema_name',
        'procedure_name',
    ];

    protected $casts = [
        'schema_name' => 'string',
        'procedure_name' => 'string',
    ];
}
