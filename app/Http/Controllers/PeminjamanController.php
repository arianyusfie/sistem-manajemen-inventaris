<?php

namespace App\Http\Controllers;

use App\Models\AsetModel;
use App\Models\LokasiModel;
use Illuminate\Support\Str;
use App\Models\PegawaiModel;
use Illuminate\Http\Request;
use App\Models\PeminjamanModel;
use Illuminate\Support\Facades\DB;
use SimpleSoftwareIO\QrCode\Facades\QrCode;

class PeminjamanController extends Controller
{
    public function index(Request $request)
    {
        $q = $request->get('q');
        $lokasi = $request->get('lokasi');
        $nip_pegawai = session('userdata')['nip_pegawai'];

        $aset = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->select(
                'tbl_aset.*',
                'tbl_kategori_aset.nama as nama_kategori',
                'tbl_lokasi_aset.nama as nama_lokasi',
                DB::raw("(SELECT tbl_peminjaman.status FROM tbl_peminjaman
                    WHERE tbl_peminjaman.id_aset = tbl_aset.id_aset
                    AND tbl_peminjaman.id_pegawai = {$nip_pegawai}
                    AND tbl_peminjaman.status NOT IN ('DITOLAK', 'SELESAI')
                    AND tbl_aset.aktif='y' LIMIT 1) as status_peminjaman"),
                DB::raw("(SELECT tbl_peminjaman.status FROM tbl_peminjaman
                    WHERE tbl_peminjaman.id_aset = tbl_aset.id_aset
                    AND tbl_peminjaman.status NOT IN ('DITOLAK', 'SELESAI')
                    AND tbl_aset.aktif='y' LIMIT 1) as status_peminjaman_pegawai")
            )
            ->where('tbl_aset.kode', 'like', '%' . strtolower($q) . '%')
            ->where('tbl_lokasi_aset.nama', 'like', '%' . strtolower($lokasi) . '%')
            ->where(['tbl_aset.aktif' => 'y'])
            ->paginate(10)
            ->withQueryString();

        return view('index', [
            'page' => 'peminjaman.peminjaman',
            'asets' => $aset
        ]);
    }

    public function data(Request $request)
    {
        $status = $request->get('status');
        $peminjam = $request->get('peminjam');

        $query = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->join('tbl_peminjaman', 'tbl_peminjaman.id_aset', '=', 'tbl_aset.id_aset')
            ->join('tbl_pegawai', 'tbl_peminjaman.id_pegawai', '=', 'tbl_pegawai.nip_pegawai')
            ->select(
                'tbl_aset.*',
                'tbl_kategori_aset.nama as nama_kategori',
                'tbl_lokasi_aset.nama as nama_lokasi',
                'tbl_pegawai.nama_pegawai',
                'tbl_pegawai.nip_pegawai',
                'tbl_peminjaman.id as id_peminjaman',
                'tbl_peminjaman.jam_peminjaman',
                'tbl_peminjaman.jam_pengembalian',
                'tbl_peminjaman.tanggal_peminjaman',
                'tbl_peminjaman.deadline_pengembalian',
                'tbl_peminjaman.tanggal_pengembalian',
                'tbl_peminjaman.keperluan',
                'tbl_peminjaman.status as status_peminjaman'
            )
            ->where(['tbl_aset.aktif' => 'y']);

        if ($status) {
            $query->where('tbl_peminjaman.status', 'like', '%' . strtolower($status) . '%');
        }

        if ($peminjam) {
            $query->where('tbl_pegawai.nama_pegawai', 'like', '%' . strtolower($peminjam) . '%');
        }

        $peminjaman = $query->paginate(10)->withQueryString();

        return view('index', [
            'page' => 'peminjaman.data-peminjaman',
            'asets' => $peminjaman
        ]);
    }

    public function post_tambah(Request $request)
    {
        $qr_code = Str::random(20);
        $id_aset = $request->id_aset;
        $nip_pegawai = session('userdata')['nip_pegawai'];

        $peminjaman = AsetModel::where(['id_aset' => $id_aset])
            ->select("tbl_aset.*", DB::raw("(SELECT tbl_peminjaman.id FROM tbl_peminjaman
                WHERE tbl_peminjaman.id_aset = tbl_aset.id_aset
                AND tbl_peminjaman.status = 'DITERIMA'
                AND tbl_aset.aktif='y' LIMIT 1) as id_peminjaman"))
            ->first();

        if (!$peminjaman) {
            return back()->with('error', 'Aset tidak ditemukan!');
        }

        if ($peminjaman->id_peminjaman) {
            return back()->with('error', 'Aset masih dipinjam oleh guru lain!');
        }

        PeminjamanModel::create([
            'id_aset'               => $id_aset,
            'id_pegawai'            => $nip_pegawai,
            'qr_code'               => $qr_code,
            'jam_peminjaman'        => $request->jam_peminjaman,
            'jam_pengembalian'      => $request->jam_pengembalian,
            'tanggal_peminjaman'    => $request->tanggal_peminjaman,
            'deadline_pengembalian' => $request->deadline_pengembalian,
            'tanggal_pengembalian'  => $request->tanggal_pengembalian,
            'keperluan'             => $request->keperluan,
            'created_at'            => date('Y-m-d H:i:s'),
        ]);

        return redirect('peminjaman/data')->with('success', 'Aset berhasil diproses. Silahkan menunggu konfirmasi dari admin!');
    }

    public function search(Request $request)
    {
        $q = $request->get('q');
        if (!$q) {
            return response()->json(['error' => 'Kode aset tidak boleh kosong'], 400);
        }

        $data = DB::table('tbl_peminjaman')
            ->join('tbl_aset', 'tbl_aset.id_aset', '=', 'tbl_peminjaman.id_aset')
            ->join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->join('tbl_pegawai', 'tbl_pegawai.nip_pegawai', '=', 'tbl_peminjaman.id_pegawai')
            ->select(
                'tbl_peminjaman.id as id_peminjaman',
                'tbl_peminjaman.status as status_peminjaman',
                'tbl_peminjaman.qr_code',
                'tbl_peminjaman.jam_peminjaman',
                'tbl_peminjaman.jam_pengembalian',
                'tbl_peminjaman.tanggal_peminjaman',
                'tbl_peminjaman.deadline_pengembalian',
                'tbl_peminjaman.tanggal_pengembalian',
                'tbl_peminjaman.keperluan',
                'tbl_aset.nama_aset',
                'tbl_aset.gambar',
                'tbl_kategori_aset.nama as nama_kategori',
                'tbl_pegawai.nama_pegawai'
            )
            ->where('tbl_aset.kode', $q)
            ->where('tbl_aset.aktif', 'y')
            ->orderByDesc('tbl_peminjaman.id')
            ->limit(1)
            ->get();

        return response()->json($data);
    }

    public function edit($id)
    {
        $peminjaman = PeminjamanModel::where(['id' => $id])->first();
        return view('index', [
            'page' => 'peminjaman.edit-peminjaman',
            'peminjaman' => $peminjaman
        ]);
    }

    public function update(Request $request)
    {
        try {
            $id_peminjaman = $request->id;
            $status = strtoupper($request->status);

            $peminjaman = PeminjamanModel::find($id_peminjaman);

            if (!$peminjaman) {
                return back()->with('error', 'Data peminjaman tidak ditemukan!');
            }

            $peminjaman->status = $status;

            if ($status === 'SELESAI') {
                $peminjaman->tanggal_pengembalian = now()->format('Y-m-d');
            }

            $peminjaman->save();

            return back()->with('success', 'Status peminjaman berhasil diperbarui!');
        } catch (\Exception $e) {
            return back()->with('error', 'Terjadi kesalahan server: ' . $e->getMessage());
        }
    }

    public function cetak()
    {
        $asets = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->join('tbl_peminjaman', 'tbl_peminjaman.id_aset', '=', 'tbl_aset.id_aset')
            ->join('tbl_pegawai', 'tbl_peminjaman.id_pegawai', '=', 'tbl_pegawai.nip_pegawai')
            ->select(
                'tbl_aset.*',
                'tbl_kategori_aset.nama as nama_kategori',
                'tbl_lokasi_aset.nama as nama_lokasi',
                'tbl_pegawai.nama_pegawai',
                'tbl_pegawai.nip_pegawai',
                'tbl_peminjaman.id as id_peminjaman',
                'tbl_peminjaman.tanggal_peminjaman',
                'tbl_peminjaman.jam_peminjaman',
                'tbl_peminjaman.jam_pengembalian',
                'tbl_peminjaman.deadline_pengembalian',
                'tbl_peminjaman.tanggal_pengembalian',
                'tbl_peminjaman.keperluan',
                'tbl_peminjaman.status as status_peminjaman'
            )
            ->where(['tbl_aset.aktif' => 'y'])
            ->get();

        return view('peminjaman.cetak', [
            'page' => 'peminjaman.cetak_data_peminjaman',
            'asets' => $asets
        ]);
    }
}