<?php

namespace Database\Seeders;

use App\Repositories\ReceptionistRepository;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\App;

class ReceptionistTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $input = [
            [
                'first_name' => 'Jashim',
                'last_name' => 'Uddin',
                'email' => 'jashim@gmail.com',
                'password' => '123456',
                'designation' => 'Receptionist',
                'qualification' => 'MCom',
                'gender' => 0,
                'status' => 1,
                'email_verified_at' => Carbon::now(),
            ],
            /*
            [
                'first_name'        => 'Moushumi',
                'last_name'         => 'Islam',
                'email'             => 'moushumi@gmail.com',
                'password'          => '123456',
                'designation'       => 'Receptionist',
                'qualification'     => 'MCom',
                'gender'            => 0,
                'status'            => 1,
                'email_verified_at' => Carbon::now(),
            ],
            */
        ];

        foreach ($input as $key => $value) {
            /** @var ReceptionistRepository $receptionist */
            $receptionist = App::make(ReceptionistRepository::class);
            $receptionist->store($input[$key], false);
        }
    }
}
