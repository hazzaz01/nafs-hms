<?php

namespace Database\Seeders;

use App\Models\HospitalSchedule;
use Illuminate\Database\Seeder;

class HospitalScheduleTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        foreach (array_keys(HospitalSchedule::WEEKDAY_FULL_NAME) as $dayOfWeek) {
            HospitalSchedule::updateOrCreate(
                ['day_of_week' => $dayOfWeek],
                [
                    'start_time' => '09:00:00',
                    'end_time' => '21:00:00',
                ]
            );
        }
    }
}
