<?php

namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class KategoriAsetSeeder extends Seeder
{
	public function run()
	{
		DB::table('tbl_kategori_aset')->insert([
			['nama' => 'Komputer', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
			['nama' => 'Furniture', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
			['nama' => 'Kendaraan', 'aktif' => 'y', 'created_at' => now(), 'updated_at' => now()],
		]);
	}
}
