<?php

namespace Database\Seeders;

use App\Repositories\DoctorRepository;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\App;

class DoctorTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $input = [
            /*
            [
                'first_name'           => 'Nusrat',
                'last_name'            => 'Jahan',
                'email'                => 'nusrat@gmail.com',
                'password'             => '123456',
                'designation'          => 'Doctor',
                'gender'               => 0,
                'qualification'        => 'MBBS',
                'status'               => 1,
                'doctor_department_id' => 1,
                'specialist'           => 'Heart',
                'email_verified_at'    => Carbon::now(),
            ],
            */
            [
                'first_name' => 'Rakibul',
                'last_name' => 'Islam',
                'email' => 'rakibul@gmail.com',
                'password' => '123456',
                'designation' => 'Doctor',
                'gender' => 0,
                'qualification' => 'MBBS',
                'status' => 1,
                'doctor_department_id' => 2,
                'specialist' => 'Liver',
                'email_verified_at' => Carbon::now(),
            ],
            /*
            [
                'first_name'           => 'Shakil',
                'last_name'            => 'Ahmed',
                'email'                => 'shakil@gmail.com',
                'password'             => '123456',
                'designation'          => 'Doctor',
                'gender'               => 0,
                'qualification'        => 'MBBS',
                'status'               => 1,
                'doctor_department_id' => 3,
                'specialist'           => 'Lungs',
                'email_verified_at'    => Carbon::now(),
            ],
            [
                'first_name'           => 'Farzana',
                'last_name'            => 'Akter',
                'email'                => 'farzana@gmail.com',
                'password'             => '123456',
                'designation'          => 'Doctor',
                'gender'               => 0,
                'qualification'        => 'MBBS',
                'status'               => 1,
                'doctor_department_id' => 4,
                'specialist'           => 'Brain',
                'email_verified_at'    => Carbon::now(),
            ],
            [
                'first_name'           => 'Mahmudul',
                'last_name'            => 'Hasan',
                'email'                => 'mahmudul@gmail.com',
                'password'             => '123456',
                'designation'          => 'Doctor',
                'gender'               => 0,
                'qualification'        => 'MBBS',
                'status'               => 1,
                'doctor_department_id' => 5,
                'specialist'           => 'Kidney',
                'email_verified_at'    => Carbon::now(),
            ],
            [
                'first_name'           => 'Tanvir',
                'last_name'            => 'Rahman',
                'email'                => 'tanvir@gmail.com',
                'password'             => '123456',
                'designation'          => 'Doctor',
                'gender'               => 0,
                'qualification'        => 'MBBS',
                'status'               => 1,
                'doctor_department_id' => 6,
                'specialist'           => 'Bones',
                'email_verified_at'    => Carbon::now(),
            ],
            */
        ];

        foreach ($input as $key => $value) {
            /** @var DoctorRepository $doctor */
            $doctor = App::make(DoctorRepository::class);
            $doctor->store($input[$key], false);
        }
    }
}
