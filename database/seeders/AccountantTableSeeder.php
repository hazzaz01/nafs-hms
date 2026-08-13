<?php

namespace Database\Seeders;

use App\Repositories\AccountantRepository;
use Carbon\Carbon;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\App;

class AccountantTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $input = [
            [
                'first_name' => 'Sumaiya',
                'last_name' => 'Islam',
                'email' => 'sumaiya@gmail.com',
                'gender' => 0,
                'password' => 123456,
                'status' => 1,
                'email_verified_at' => Carbon::now(),
            ],
            /*
            [
                'first_name'        => 'Taslima',
                'last_name'         => 'Khatun',
                'email'             => 'taslima@gmail.com',
                'gender'            => 0,
                'password'          => 123456,
                'status'            => 1,
                'email_verified_at' => Carbon::now(),
            ],
            */
        ];

        foreach ($input as $key => $value) {
            /** @var AccountantRepository $accountant */
            $accountant = App::make(AccountantRepository::class);
            $accountant->store($input[$key], false);
        }
    }
}
