<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use DB;

class UsersSeeder extends Seeder
{
	public function run()
	{
        // Hapus semua data sebelumnya
		DB::table('users')->truncate();

        // Data dummy
		$users = [
			[
				'name' => 'Admin SMKSA',
				'email' => 'admin@gmail.com',
				'email_verified_at' => now(),
                'password' => Hash::make('admin12345'), // Ganti dengan password sesuai kebijakan keamanan
                'remember_token' => Str::random(10),
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
            	'name' => 'User1',
            	'email' => 'user1@gmail.com',
            	'email_verified_at' => now(),
                'password' => Hash::make('user12345'), // Ganti dengan password sesuai kebijakan keamanan
                'remember_token' => Str::random(10),
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
            	'name' => 'User2',
            	'email' => 'user2@gmail.com',
            	'email_verified_at' => now(),
                'password' => Hash::make('user54321'), // Ganti dengan password sesuai kebijakan keamanan
                'remember_token' => Str::random(10),
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ];

        // Insert data ke tabel users
        DB::table('users')->insert($users);
    }
}
