<?php

namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class LokasiAsetSeeder extends Seeder
{
	public function run()
	{
		DB::table('tbl_lokasi_aset')->insert([
			['nama' => 'Gudang Utama', 'alamat' => 'Jl. Industri No.1', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
			['nama' => 'Gudang IT', 'alamat' => 'Jl. Teknologi No.2', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
			['nama' => 'Gudang HRD', 'alamat' => 'Jl. Sumber Daya No.3', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
		]);
	}
}
