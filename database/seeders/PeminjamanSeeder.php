<?php

namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class PeminjamanSeeder extends Seeder
{
	public function run()
	{
		DB::table('tbl_peminjaman')->insert([
			[
				'id_pegawai' => 123456,
                'id_aset' => 1, // Laptop Lenovo
                'qr_code' => 'QR001',
                'tanggal_peminjaman' => now(),
                'deadline_pengembalian' => now()->addDays(7),
                'keperluan' => 'Proyek IT',
                'status' => 'PROSES',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
            	'id_pegawai' => 123457,
                'id_aset' => 2, // Kursi Kantor
                'qr_code' => 'QR002',
                'tanggal_peminjaman' => now(),
                'deadline_pengembalian' => now()->addDays(3),
                'keperluan' => 'Penggunaan sehari-hari',
                'status' => 'DITERIMA',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
	}
}
