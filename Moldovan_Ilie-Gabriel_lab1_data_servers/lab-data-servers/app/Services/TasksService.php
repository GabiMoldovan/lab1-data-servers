<?php

namespace App\Services;

use App\Repositories\TasksRepository;

class TasksService
{
    public function __construct(
        private TasksRepository $tasksRepository,
    ) {}
    public function getAllProceduresThatUserCanUse()
    {
        return $this->tasksRepository->getAllProceduresThatUserCanUse();
    }

    public function getPercentileCode()
    {
        $code = $this->tasksRepository->getPercentileCode();

        $code = $this->convertPercentileCodeFromArrayToString($code);

        return $code;
    }

    private function convertPercentileCodeFromArrayToString(array $codeLines): string
    {
        return implode(
            PHP_EOL,
            array_map(
                fn ($line) => rtrim($line->text ?? '', "\r\n"),
                $codeLines
            )
        );
    }

}
