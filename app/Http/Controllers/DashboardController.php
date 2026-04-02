<?php

namespace App\Http\Controllers;

use App\Models\AsetModel;
use App\Models\PegawaiModel;
use App\Models\PeminjamanModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Carbon\Carbon;

class DashboardController extends Controller
{
    public function index()
    {
        $page = 'dashboard';

        // Jika user bukan ADMIN
        if (session('userdata')['status'] != 'ADMIN') {
            $id_pegawai = session('userdata')['nip_pegawai'];
            $page = 'peminjaman.peminjaman-pegawai';

            $asets = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
                ->join('tbl_peminjaman', 'tbl_peminjaman.id_aset', '=', 'tbl_aset.id_aset')
                ->select(
                    'tbl_aset.*',
                    'tbl_kategori_aset.nama as nama_kategori',
                    'tbl_peminjaman.id as id_peminjaman',
                    'tbl_peminjaman.tanggal_peminjaman',
                    'tbl_peminjaman.deadline_pengembalian',
                    'tbl_peminjaman.tanggal_pengembalian',
                    'tbl_peminjaman.keperluan',
                    'tbl_peminjaman.status as status_peminjaman'
                )
                ->where(['tbl_aset.aktif' => 'y', 'id_pegawai' => $id_pegawai])
                ->get();

            return view('index', [
                'page' => $page,
                'asets' => $asets
            ]);
        }

        // Data grafik peminjaman per bulan
        $peminjaman_per_bulan = PeminjamanModel::selectRaw('MONTH(tanggal_peminjaman) as bulan, COUNT(*) as total')
            ->whereYear('tanggal_peminjaman', Carbon::now()->year)
            ->groupBy('bulan')
            ->orderBy('bulan')
            ->pluck('total', 'bulan');

        $data_bulanan = [];
        for ($i = 1; $i <= 12; $i++) {
            $data_bulanan[$i] = $peminjaman_per_bulan[$i] ?? 0;
        }

        // Data kondisi aset
        $aset_baik = AsetModel::where('kondisi', 'Baik')->count();
        $aset_kurang_baik = AsetModel::where('kondisi', 'Kurang Baik')->count();
        $aset_rusak = AsetModel::where('kondisi', 'Rusak')->count();

        // --- Ambil data peminjaman yang sudah melewati deadline dan belum selesai ---
        $tanggal_hari_ini = Carbon::now()->toDateString();

        // --- Total peminjaman yang masih dipinjam (PROSES atau DITERIMA) ---
        $total_peminjaman = PeminjamanModel::whereIn('status', ['PROSES', 'DITERIMA'])->count();

        // --- Return ke view dashboard ---
        return view('index', [
            'page' => $page,
            'total_pegawai' => PegawaiModel::count(),
            'total_aset' => AsetModel::count(),
            'total_peminjaman' => $total_peminjaman,
            'chart_labels' => json_encode([
                'Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'
            ]),
            'chart_data' => json_encode(array_values($data_bulanan)),
            'aset_baik' => $aset_baik,
            'aset_kurang_baik' => $aset_kurang_baik,
            'aset_rusak' => $aset_rusak,
        ]);
    }
}
