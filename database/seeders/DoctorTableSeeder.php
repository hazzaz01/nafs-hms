<?php

namespace Database\Seeders;

use App\Models\Doctor;
use App\Models\DoctorDepartment;
use App\Models\Schedule;
use App\Models\ScheduleDay;
use App\Models\User;
use App\Repositories\DoctorRepository;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\App;
use Illuminate\Support\Facades\DB;
use RuntimeException;

class DoctorTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $this->call(HospitalScheduleTableSeeder::class);

        $doctors = [
            [
                'first_name' => 'Kamal',
                'last_name' => 'Hossain',
                'email' => 'kamal.hossain@nafs.test',
                'department' => 'Dental',
                'specialist' => 'Dentistry',
                'gender' => 0,
            ],
            [
                'first_name' => 'Ayesha',
                'last_name' => 'Rahman',
                'email' => 'ayesha.rahman@nafs.test',
                'department' => 'Cardiology',
                'specialist' => 'Cardiology',
                'gender' => 1,
            ],
            [
                'first_name' => 'Nusrat',
                'last_name' => 'Jahan',
                'email' => 'nusrat.jahan@nafs.test',
                'department' => 'Neurology',
                'specialist' => 'Neurology',
                'gender' => 1,
            ],
            [
                'first_name' => 'Farhan',
                'last_name' => 'Kabir',
                'email' => 'farhan.kabir@nafs.test',
                'department' => 'Gastroenterology',
                'specialist' => 'Gastroenterology',
                'gender' => 0,
            ],
            [
                'first_name' => 'Samira',
                'last_name' => 'Ahmed',
                'email' => 'samira.ahmed@nafs.test',
                'department' => 'Orthopedics',
                'specialist' => 'Orthopedics',
                'gender' => 1,
            ],
            [
                'first_name' => 'Tanvir',
                'last_name' => 'Islam',
                'email' => 'tanvir.islam@nafs.test',
                'department' => 'Urology',
                'specialist' => 'Urology',
                'gender' => 0,
            ],
        ];

        DB::transaction(function () use ($doctors): void {
            /** @var DoctorRepository $doctorRepository */
            $doctorRepository = App::make(DoctorRepository::class);

            foreach ($doctors as $doctorData) {
                $departmentId = DoctorDepartment::where('title', $doctorData['department'])->value('id');

                if (! $departmentId) {
                    throw new RuntimeException("Doctor department [{$doctorData['department']}] does not exist.");
                }

                $user = User::where('email', $doctorData['email'])->first();

                if (! $user) {
                    $doctorRepository->store([
                        'first_name' => $doctorData['first_name'],
                        'last_name' => $doctorData['last_name'],
                        'email' => $doctorData['email'],
                        'password' => '123456',
                        'designation' => 'Doctor',
                        'phone' => null,
                        'gender' => $doctorData['gender'],
                        'qualification' => 'MBBS',
                        'status' => 1,
                        'doctor_department_id' => $departmentId,
                        'specialist' => $doctorData['specialist'],
                        'description' => "Sample {$doctorData['specialist']} doctor.",
                        'appointment_charge' => 1000,
                        'email_verified_at' => Carbon::now(),
                    ], false);

                    $user = User::where('email', $doctorData['email'])->firstOrFail();
                }

                $doctor = Doctor::where('user_id', $user->id)->first();

                if (! $doctor) {
                    throw new RuntimeException("User [{$doctorData['email']}] exists but is not linked to a doctor.");
                }

                $schedule = Schedule::firstOrCreate(
                    ['doctor_id' => $doctor->id],
                    ['per_patient_time' => '00:30:00']
                );

                foreach (array_keys(Schedule::days) as $day) {
                    ScheduleDay::firstOrCreate(
                        [
                            'doctor_id' => $doctor->id,
                            'schedule_id' => $schedule->id,
                            'available_on' => $day,
                        ],
                        [
                            'available_from' => '10:00:00',
                            'available_to' => '18:00:00',
                        ]
                    );
                }
            }
        });
    }
}
