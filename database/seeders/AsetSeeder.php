<?php

namespace Database\Seeders;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class AsetSeeder extends Seeder
{
	public function run()
	{
		DB::table('tbl_aset')->insert([
			[
				'kode' => 'AST001',
				'qr_code' => 'QR001',
                'id_kategori' => 1, // Komputer
                'nip_pegawai' => 123456,
                'nama_aset' => 'Laptop Lenovo',
                'tanggal_pembelian' => '2023-01-01',
                'nilai_aset' => 15000000,
                'id_lokasi' => 1, // Gudang Utama
                'detail_aset' => 'Laptop Lenovo Core i7',
                'gambar' => 'laptop_lenovo.jpg',
                'kondisi' => 'Baik',
                'aktif' => 'y',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
            	'kode' => 'AST002',
            	'qr_code' => 'QR002',
                'id_kategori' => 2, // Furniture
                'nip_pegawai' => 123457,
                'nama_aset' => 'Kursi Kantor',
                'tanggal_pembelian' => '2022-12-15',
                'nilai_aset' => 500000,
                'id_lokasi' => 2, // Gudang IT
                'detail_aset' => 'Kursi Kantor Ergonomis',
                'gambar' => 'kursi_kantor.jpg',
                'kondisi' => 'Baik',
                'aktif' => 'y',
                'created_at' => now(),
                'updated_at' => now(),
            ],
        ]);
	}
}
