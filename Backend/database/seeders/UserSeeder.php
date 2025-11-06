<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::create([
            'name' => "Fahrulloh",
            'email' => 'fahrulloh@gmail.com',
            'password' => Hash::make(123),
            'role' => 'admin'
        ]);

        // User::create([
        //     'name' => "Instruktor",
        //     'email' => 'instruktor@gmail.com',
        //     'password' => Hash::make(123),
        //     'role' => 'instructor'
        // ]);

        // User::create([
        //     'name' => "Guru",
        //     'email' => 'guru@gmail.com',
        //     'password' => Hash::make(123),
        //     'role' => 'instructor'
        // ]);
    }
}
