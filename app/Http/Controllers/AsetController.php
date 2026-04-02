<?php

namespace App\Http\Controllers;

use App\Models\AsetModel;
use App\Models\LokasiModel;
use Illuminate\Support\Str;
use App\Models\PegawaiModel;
use Illuminate\Http\Request;
use App\Models\KategoriModel;
use Illuminate\Support\Facades\Hash;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
use Illuminate\Support\Facades\DB;
use App\Models\RiwayatAsetModel;

class AsetController extends Controller
{
    public function index(Request $request)
    {
        $lokasi = $request->get('lokasi');
        $q = $request->get('q');
        $kondisi = $request->get('kondisi');

        $query = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->select('tbl_aset.*', 'tbl_kategori_aset.nama as nama_kategori')
            ->where(['tbl_aset.aktif' => 'y']);

        if ($lokasi) {
            $query->where('tbl_aset.id_lokasi', $lokasi);
        }

        if ($q) {
            $query->whereRaw("tbl_aset.kode COLLATE utf8mb4_general_ci LIKE ?", ["%{$q}%"]);
        }

        if ($kondisi) {
            $query->where('tbl_aset.kondisi', strtoupper($kondisi));
        }

        // Ganti ->get() dengan ->paginate() agar ringan & pakai Bootstrap pagination
        $asset = $query->paginate(10)->withQueryString();

        return view('index', [
            'page' => 'aset.aset',
            'asets' => $asset
        ]);
    }

    public function tambah()
    {
        return view('index', [
            'page' => 'aset.tambah-aset',
            'kategoris' => KategoriModel::where(['aktif' => 'y'])->get(),
            'pegawais' => PegawaiModel::where(['aktif' => 'y'])->get(),
            'lokasis' => LokasiModel::where(['aktif' => 'y'])->get(),
            'kondisis' => ['Baik', 'Kurang Baik', 'Rusak'],
        ]);
    }

    public function post_tambah(Request $request)
    {
        $gambar = null;
        if ($request->file('gambar')) {
            $gambar_extension = $request->file('gambar')->extension();
            if (!in_array($gambar_extension, ['jpg', 'jpeg', 'png', 'gif'])) {
                return back()->withInput()->with('error', 'Type gambar yang diijinkan jpg,jpeg,png,gif!');
            }
            $gambar = $request->file('gambar')->store('public/gambar_aset');
            $gambar = str_replace('public/', '', $gambar);
        }

        \DB::statement("SET NAMES 'utf8mb4' COLLATE 'utf8mb4_general_ci'");
        \DB::statement("SET SESSION collation_connection = 'utf8mb4_general_ci'");

        $prefix = 'AST-';
        $count = \DB::table('tbl_aset')
            ->whereRaw("kode COLLATE utf8mb4_general_ci LIKE ?", ["{$prefix}%"])
            ->count();

        $kodeBaru = $prefix . str_pad($count + 1, 4, '0', STR_PAD_LEFT);
        $qr_code = $kodeBaru;

        AsetModel::create([
            'kode' => $kodeBaru,
            'qr_code' => $qr_code,
            'nama_aset' => $request->nama,
            'id_kategori' => $request->id_kategori,
            'tanggal_pembelian' => $request->tanggal_pembelian,
            'nilai_aset' => $request->nilai_aset,
            'id_lokasi' => $request->lokasi_aset,
            'detail_aset' => $request->detail_aset,
            'kondisi' => $request->kondisi,
            'gambar' => $gambar ?? null,
            'created_at' => now(),
            'updated_at' => now(),
        ]);

        return redirect()->route('aset.aset')->with('success', 'Aset berhasil ditambah dengan kode otomatis!');
    }

    public function edit($id)
    {
        $aset = AsetModel::where(['id_aset' => $id])
            ->join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->select('tbl_aset.*', 'tbl_kategori_aset.nama as nama_kategori')
            ->first();

        return view('index', [
            'page' => 'aset.edit-aset',
            'kategoris' => KategoriModel::where(['aktif' => 'y'])->get(),
            'pegawais' => PegawaiModel::where(['aktif' => 'y'])->get(),
            'lokasis' => LokasiModel::where(['aktif' => 'y'])->get(),
            'kondisis' => ['Baik', 'Kurang Baik', 'Rusak'],
            'aset' => $aset
        ]);
    }

public function post_edit($id, Request $request)
{
    $aset = AsetModel::find($id);
    if (!$aset) {
        return back()->withInput()->with('error', 'Aset tidak ditemukan!');
    }

    $namaPegawai = session('userdata')['nama_pegawai'] ?? 'Unknown';

    // Cek field yang berubah dan catat riwayat
    $fieldsToTrack = [
        'kondisi'     => ['label' => 'Kondisi',     'request_key' => 'kondisi'],
        'id_lokasi'   => ['label' => 'Lokasi',      'request_key' => 'lokasi_aset'],
        'detail_aset' => ['label' => 'Keterangan',  'request_key' => 'detail_aset'],
    ];

    foreach ($fieldsToTrack as $column => $info) {
        $nilaiLama = $aset->$column;
        $nilaiBaru = $request->input($info['request_key']);

        // Khusus lokasi, simpan nama lokasi bukan id
        if ($column === 'id_lokasi' && $nilaiBaru) {
            $lokasiLama = \App\Models\LokasiModel::find($nilaiLama);
            $lokasiBaru = \App\Models\LokasiModel::find($nilaiBaru);
            $nilaiLama  = $lokasiLama->nama ?? $nilaiLama;
            $nilaiBaru  = $lokasiBaru->nama ?? $nilaiBaru;
        }

        if ($nilaiLama != $nilaiBaru && $nilaiBaru !== null) {
            RiwayatAsetModel::create([
                'id_aset'      => $id,
                'kode_aset'    => $aset->kode,
                'nama_aset'    => $aset->nama_aset,
                'field_diubah' => $info['label'],
                'nilai_lama'   => $nilaiLama,
                'nilai_baru'   => $nilaiBaru,
                'diubah_oleh'  => $namaPegawai,
            ]);
        }
    }

    $gambar = null;
    if ($request->file('gambar')) {
        $gambar_extension = $request->file('gambar')->extension();
        if (!in_array($gambar_extension, ['jpg', 'jpeg', 'png', 'gif'])) {
            return back()->withInput()->with('error', 'Type gambar yang diijinkan jpg,jpeg,png,gif!');
        }
        $gambar = $request->file('gambar')->store('public/gambar_aset');
        $gambar = str_replace('public/', '', $gambar);
    }

    $request->qr_code = $request->kode;
    $data_aset = [
        'kode'               => $request->kode,
        'qr_code'            => $request->qr_code,
        'nama_aset'          => $request->nama,
        'id_kategori'        => $request->id_kategori,
        'tanggal_pembelian'  => $request->tanggal_pembelian,
        'nilai_aset'         => $request->nilai_aset,
        'id_lokasi'          => $request->lokasi_aset,
        'detail_aset'        => $request->detail_aset,
        'kondisi'            => $request->kondisi,
        'updated_at'         => now(),
    ];

    if ($gambar) $data_aset['gambar'] = $gambar;

    $aset->where(['id_aset' => $id])->update($data_aset);

    return redirect()->route('aset.aset')->with('success', 'Aset berhasil diedit');
}

    public function delete($id, Request $request)
    {
        $aset = AsetModel::find($id);
        if (!$aset) {
            return back()->withInput()->with('error', 'Aset tidak ditemukan!');
        }

        $aset->where(['id_aset' => $id])->update(['aktif' => 't']);
        return redirect()->route('aset.aset');
    }

    public function cetak()
    {
        $aset = AsetModel::join('tbl_kategori_aset', 'tbl_kategori_aset.id_kategori', '=', 'tbl_aset.id_kategori')
            ->join('tbl_lokasi_aset', 'tbl_lokasi_aset.id_lokasi', '=', 'tbl_aset.id_lokasi')
            ->select('tbl_aset.*', 'tbl_kategori_aset.nama as nama_kategori', 'tbl_lokasi_aset.nama as nama_lokasi')
            ->where(['tbl_aset.aktif' => 'y'])
            ->get();

        return view('aset.cetak', ['asets' => $aset]);
    }

    public function pindai(Request $request)
    {
        $aset = null;

        if ($request->has('q')) {
            $aset = AsetModel::where('kode', $request->q)
                ->orWhere('qr_code', $request->q)
                ->with(['kategori', 'lokasi'])
                ->first();
        }

        return view('pindai', compact('aset'));
    }

public function updateKondisi(Request $request, $id)
{
    $request->validate([
        'kondisi' => 'required|string|max:50',
    ]);

    $aset = AsetModel::find($id);
    if (!$aset) {
        return back()->with('error', 'Aset tidak ditemukan!');
    }

    $namaPegawai = session('userdata')['nama_pegawai'] ?? 'Unknown';

    // Catat riwayat jika kondisi berubah
    if ($aset->kondisi !== $request->kondisi) {
        RiwayatAsetModel::create([
            'id_aset'      => $id,
            'kode_aset'    => $aset->kode,
            'nama_aset'    => $aset->nama_aset,
            'field_diubah' => 'Kondisi',
            'nilai_lama'   => $aset->kondisi,
            'nilai_baru'   => $request->kondisi,
            'diubah_oleh'  => $namaPegawai,
        ]);
    }

    $aset->update([
        'kondisi'    => $request->kondisi,
        'updated_at' => now(),
    ]);

    return back()->with('success', 'Kondisi aset berhasil diperbarui!');
}
}