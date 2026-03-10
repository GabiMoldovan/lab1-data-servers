<?php

namespace App\Livewire;

use App\Services\EntitiesService;
use App\Services\TasksService;
use Livewire\Attributes\On;
use Livewire\Component;

class LabOneDataServers extends Component
{
    // Contexts:
    // show_table_data - show data from entities tables
    // show_view_data - show the data from the view that determines the list of stocked procedures that the user can use
    // show_source_text_procedure - the procedure that returns the text source
    public string $context;

    // contexts:
    // patients, doctors, appointments, drugs, prescriptions
    public string $showTableDataContext;

    public $entities;

    public $procedures = [];

    public $percentileCode = '';

    #[On('changeContextEvent')]
    public function onChangeContext($selectedAction, EntitiesService $entitiesService, TasksService $tasksService)
    {
        $this->context = $selectedAction;

        if ($this->context == 'show_table_data') {
            $this->showTableDataContext = 'patients';
            $this->entities = $entitiesService->getAll($this->showTableDataContext);
        } elseif ($this->context == 'show_view_data') {
            $this->procedures = $tasksService->getAllProceduresThatUserCanUse();
        } elseif ($this->context == 'show_source_text_procedure') {
            $this->percentileCode = $tasksService->getPercentileCode();
        }
    }

    #[On('changeTableDataContextEvent')]
    public function onChangeTableDataContext($selectedEntityType, EntitiesService $entitiesService)
    {
        $this->showTableDataContext = $selectedEntityType;

        $this->entities = $entitiesService->getAll($this->showTableDataContext);
    }

    public function mount(EntitiesService $entitiesService)
    {
        $this->context = 'show_table_data';
        $this->showTableDataContext = 'patients';
        $this->entities = $entitiesService->getAll($this->showTableDataContext);
    }

    public function render()
    {
        return view('livewire.lab-one-data-servers');
    }
}
