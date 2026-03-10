<div class="space-y-6">
    <select name="actionType" id="actionType" class="form-select select2-action"
        wire:model="context">
        <option value="show_table_data">Tabele entitati</option>
        <option value="show_view_data">Lista proceduri stocate</option>
        <option value="show_source_text_procedure">Executie procedura text sursa</option>
    </select>

    @if($context === 'show_table_data')
        <select name="entityType" id="entityType" class="form-select select2-entity"
                wire:model="showTableDataContext">
            <option value="patients">Pacienti</option>
            <option value="doctors">Doctori</option>
            <option value="appointments">Programari</option>
            <option value="drugs">Medicamente</option>
            <option value="prescriptions">Prescriptii</option>
        </select>
    @endif

    <div>
        @if($context == 'show_table_data')
            <div class="overflow-hidden rounded-lg border border-gray-200 bg-white shadow-sm">
                <div class="border-b border-gray-200 px-4 py-3">
                    <h2 class="text-lg font-semibold text-gray-900">
                        @if($showTableDataContext == 'patients')
                            Tabel pacienti
                        @elseif($showTableDataContext == 'doctors')
                            Tabel doctori
                        @elseif($showTableDataContext == 'appointments')
                            Tabel programari
                        @elseif($showTableDataContext == 'drugs')
                            Tabel medicamente
                        @elseif($showTableDataContext == 'prescriptions')
                            Tabel prescriptii
                        @endif
                    </h2>
                </div>

                <div class="overflow-x-auto">
                    <table class="min-w-full divide-y divide-gray-200">
                        <thead class="bg-gray-50">
                        <tr>
                            @if($showTableDataContext == 'patients')
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Prenume</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Nume</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Data nasterii</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Telefon</th>
                            @elseif($showTableDataContext == 'doctors')
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Prenume</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Nume</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Specializare</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Telefon</th>
                            @elseif($showTableDataContext == 'appointments')
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Patient ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Doctor ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Data programarii</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Diagnostic</th>
                            @elseif($showTableDataContext == 'drugs')
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Nume</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Producator</th>
                            @elseif($showTableDataContext == 'prescriptions')
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Doctor ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Patient ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Appointment ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Drug ID</th>
                                <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Dozaj</th>
                            @endif
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200 bg-white">
                        @forelse($entities as $entity)
                            <tr class="hover:bg-gray-50">
                                @if($showTableDataContext == 'patients')
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->first_name }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->last_name }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->born_date }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->phone_number }}</td>
                                @elseif($showTableDataContext == 'doctors')
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->first_name }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->last_name }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->specialization }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->phone_number }}</td>
                                @elseif($showTableDataContext == 'appointments')
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->patient_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->doctor_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->appointment_date }}</td>
                                    <td class="px-4 py-3 text-sm text-gray-700">{{ $entity->diagnostic }}</td>
                                @elseif($showTableDataContext == 'drugs')
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->name }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->producer }}</td>
                                @elseif($showTableDataContext == 'prescriptions')
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->doctor_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->patient_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->appointment_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->drug_id }}</td>
                                    <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $entity->dosage }}</td>
                                @endif
                            </tr>
                        @empty
                            <tr>
                                <td
                                    class="px-4 py-6 text-center text-sm text-gray-500"
                                    colspan="{{ $showTableDataContext === 'drugs' ? 3 : ($showTableDataContext === 'prescriptions' ? 6 : 5) }}"
                                >
                                    Nu exista inregistrari pentru acest tip de entitate.
                                </td>
                            </tr>
                        @endforelse
                        </tbody>
                    </table>
                </div>
            </div>

        @elseif($context == 'show_view_data')
            <div class="overflow-hidden rounded-lg border border-gray-200 bg-white shadow-sm">
                <div class="border-b border-gray-200 px-4 py-3">
                    <h2 class="text-lg font-semibold text-gray-900">
                        Lista proceduri stocate
                    </h2>
                </div>

                <div class="overflow-x-auto">
                    <table class="min-w-full divide-y divide-gray-200">
                        <thead class="bg-gray-50">
                        <tr>
                            <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Schema</th>
                            <th class="px-4 py-3 text-left text-sm font-semibold text-gray-900">Nume procedura</th>
                        </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200 bg-white">
                        @forelse($procedures as $procedure)
                            <tr class="hover:bg-gray-50">
                                <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $procedure->schema_name }}</td>
                                <td class="whitespace-nowrap px-4 py-3 text-sm text-gray-700">{{ $procedure->procedure_name }}</td>
                            </tr>
                        @empty
                            <tr>
                                <td class="px-4 py-6 text-center text-sm text-gray-500" colspan="2">
                                    Nu exista proceduri disponibile.
                                </td>
                            </tr>
                        @endforelse
                        </tbody>
                    </table>
                </div>
            </div>

        @elseif($context == 'show_source_text_procedure')
            <div class="overflow-hidden rounded-lg border border-gray-200 bg-white shadow-sm">
                <div class="border-b border-gray-200 px-4 py-3">
                    <h2 class="text-lg font-semibold text-gray-900">
                        Cod procedura
                    </h2>
                </div>

                <div class="p-4">
                    <textarea
                        class="min-h-[900px] w-full rounded-md border border-gray-300 bg-gray-50 px-4 py-3 font-mono text-sm text-gray-700 focus:border-gray-300 focus:outline-none focus:ring-0"
                        readonly
                    >{{ $percentileCode }}</textarea>
                </div>
            </div>
        @endif
    </div>

</div>
