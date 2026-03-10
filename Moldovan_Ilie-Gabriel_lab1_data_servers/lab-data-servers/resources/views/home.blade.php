<x-layout>
    <x-slot:heading>
        Lab1 Data Servers
    </x-slot:heading>

    <div class="lab-one-wrapper">
        @livewire('lab-one-data-servers')
    </div>
</x-layout>


<script>
    function init_select2()
    {
        $('#actionType').select2().on('change', function () {
            Livewire.dispatch('changeContextEvent',  $(this).val() );
        });

        $('#entityType').select2().on('change', function ()
        {
            Livewire.dispatch('changeTableDataContextEvent',  $(this).val() );
        });

    }

    document.addEventListener("livewire:initialized", init_select2);

    Livewire.hook("morphed", init_select2);
</script>

