<?php

namespace Database\Seeders;

use App\Models\Setting;
use Illuminate\Database\Seeder;

class SettingsTableSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $imageUrl = ('web/img/logo.jpg');

        Setting::create(['key' => 'app_name', 'value' => 'NAFS HMS']);
        Setting::create(['key' => 'app_logo', 'value' => $imageUrl]);
        Setting::create(['key' => 'company_name', 'value' => 'NAFS Technologies']);
        Setting::create(['key' => 'current_currency', 'value' => 'bdt']);
        Setting::create(['key' => 'hospital_address', 'value' => 'House 12, Road 5, Dhanmondi, Dhaka 1205, Bangladesh']);
        Setting::create(['key' => 'hospital_email', 'value' => 'cityhospital@gmail.com']);
        Setting::create(['key' => 'hospital_phone', 'value' => '+8801712345678']);
        Setting::create(['key' => 'hospital_from_day', 'value' => 'Mon to Fri']);
        Setting::create(['key' => 'hospital_from_time', 'value' => '9 AM to 9 PM']);
    }
}
