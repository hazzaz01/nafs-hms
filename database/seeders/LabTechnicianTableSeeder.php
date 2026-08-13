<?php

namespace Database\Seeders;

use App\Repositories\LabTechnicianRepository;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\App;

class LabTechnicianTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $input = [
            [
                'first_name' => 'Zahid',
                'last_name' => 'Hasan',
                'email' => 'zahid@gmail.com',
                'password' => '123456',
                'designation' => 'Lab Technician',
                'gender' => 0,
                'qualification' => 'BSc',
                'status' => 1,
                'email_verified_at' => Carbon::now(),
            ],
            /*
            [
                'first_name'        => 'Nazmul',
                'last_name'         => 'Haque',
                'email'             => 'nazmul@gmail.com',
                'password'          => '123456',
                'designation'       => 'Lab Technician',
                'gender'            => 0,
                'qualification'     => 'BSc',
                'status'            => 1,
                'email_verified_at' => Carbon::now(),
            ],
            */
        ];

        foreach ($input as $key => $value) {
            /** @var LabTechnicianRepository $labTechnician */
            $labTechnician = App::make(LabTechnicianRepository::class);
            $labTechnician->store($input[$key], false);
        }
    }
}
