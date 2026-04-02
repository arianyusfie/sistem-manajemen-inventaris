<?php

namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class PegawaiSeeder extends Seeder
{
	public function run()
	{
		DB::table('tbl_pegawai')->insert([
			[
				'nip_pegawai' => 123456,
				'nama_pegawai' => 'admin',
				'jenis_kelamin' => 'Laki-laki',
				'no_telepon' => 628123456789,
                'status' => 'ADMIN',
                'username' => 'admin',
                'password' => Hash::make('admin'),
                'aktif' => 'y',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
            	'nip_pegawai' => 123457,
            	'nama_pegawai' => 'Mohamad Arian Yusfie',
            	'jenis_kelamin' => 'Laki-laki',
            	'no_telepon' => 628987654321,
                'status' => 'USER',
                'username' => 'yusfie',
                'password' => Hash::make('yusfie'),
                'aktif' => 'y',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
	}
}
