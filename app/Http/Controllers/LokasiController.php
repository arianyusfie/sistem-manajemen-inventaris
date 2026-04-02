<?php

namespace App\Http\Controllers;

use App\Models\LokasiModel;
use Illuminate\Http\Request;
use RealRashid\SweetAlert\Facades\Alert;
use Barryvdh\DomPDF\Facade\Pdf;
use SimpleSoftwareIO\QrCode\Facades\QrCode;
class LokasiController extends Controller
{
    public function index(Request $request)
    {
        $q = $request->get('q');
        if ($q) {
            $lokasi = LokasiModel::where('aktif', 'y')
                ->whereRaw('LOWER(nama) LIKE ?', ['%' . strtolower($q) . '%'])
                ->get();
        } else {
            $lokasi = LokasiModel::where('aktif', 'y')->get();
        }

        return view('index', [
            'page' => 'lokasi.lokasi',
            'lokasis' => $lokasi
        ]);
    }

    public function tambah()
    {
        return view('index', [
            'page' => 'lokasi.tambah-lokasi'
        ]);
    }

    public function post_tambah(Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:100',
            'alamat' => 'required|string|max:255',
        ]);

        LokasiModel::create([
            'nama' => $request->nama,
            'alamat' => $request->alamat,
            'aktif' => 'y',
            'created_at' => now(),
        ]);

        return redirect()->route('lokasi.lokasi')->with('success', 'Lokasi berhasil ditambahkan.');
    }

    public function edit($id)
    {
        $lokasi = LokasiModel::where('id_lokasi', $id)->first();

        if (!$lokasi) {
            return redirect()->route('lokasi.lokasi')->with('error', 'Data lokasi tidak ditemukan.');
        }

        return view('index', [
            'page' => 'lokasi.edit-lokasi',
            'lokasi' => $lokasi
        ]);
    }

    public function post_edit($id, Request $request)
    {
        $request->validate([
            'nama' => 'required|string|max:100',
            'alamat' => 'required|string|max:255',
        ]);

        $lokasi = LokasiModel::where('id_lokasi', $id)->first();

        if (!$lokasi) {
            return back()->withInput()->with('error', 'Lokasi tidak ditemukan!');
        }

        $lokasi->update([
            'nama' => $request->nama,
            'alamat' => $request->alamat,
            'updated_at' => now(),
        ]);

        return redirect()->route('lokasi.lokasi')->with('success', 'Lokasi berhasil diedit.');
    }

    public function delete($id)
    {
        $lokasi = LokasiModel::where('id_lokasi', $id)->first();

        if (!$lokasi) {
            return back()->with('error', 'Lokasi tidak ditemukan!');
        }

        $lokasi->update(['aktif' => 't']);
        return redirect()->route('lokasi.lokasi')->with('success', 'Lokasi berhasil dihapus.');
    }


    public function detail($id, Request $request)
    {
        $lokasi = LokasiModel::where('id_lokasi', $id)->where('aktif', 'y')->firstOrFail();

        if (!$lokasi) {
            return redirect()->route('lokasi.lokasi')->with('error', 'Lokasi tidak ditemukan.');
        }

        $asets = $lokasi->aset()
            ->with('kategori')
            ->where('aktif', 'y')
            ->paginate(10)
            ->withQueryString();

        return view('index', [
            'page' => 'lokasi.detail',
            'lokasi' => $lokasi,
            'asets' => $asets,
        ]);
    }

public function cetakPDF($id, Request $request)
{
    $lokasi = LokasiModel::with(['aset.kategori'])->findOrFail($id);

    $semester     = $request->get('semester', 'Ganjil');
    $tahunMulai   = $request->get('tahun_mulai', date('Y'));
    $tahunAkhir   = $request->get('tahun_akhir', date('Y') + 1);
    $tanggalCetak = $request->get('tanggal_cetak', date('Y-m-d'));
    $tahunAjaran  = $tahunMulai . '/' . $tahunAkhir;

    $asets = $lokasi->aset->map(function ($aset) {
        $svg        = QrCode::format('svg')->size(80)->generate($aset->qr_code);
        $base64     = base64_encode($svg);
        $aset->qr_image = 'data:image/svg+xml;base64,' . $base64;
        return $aset;
    });

    $pdf = Pdf::loadView('lokasi.pdf', compact(
            'lokasi', 'asets',
            'semester', 'tahunAjaran', 'tanggalCetak'
        ))
        ->setPaper('a4', 'landscape');

    $namaFile = 'Laporan_Aset_' . $lokasi->nama . '_' . $semester . '_' . str_replace('/', '-', $tahunAjaran) . '.pdf';

return $pdf->stream($namaFile);
}
    public function cetakQRCode($id)
    {
    $lokasi = LokasiModel::with('aset')->findOrFail($id);

    // Generate QR Code base64 (SVG agar tidak butuh Imagick)
    $asets = $lokasi->aset->map(function ($aset) {
        $svg = QrCode::format('svg')->size(120)->generate($aset->qr_code);
        $base64 = base64_encode($svg);
        $aset->qr_image = 'data:image/svg+xml;base64,' . $base64;
        return $aset;
    });

    // Load view khusus QR Code
    $pdf = Pdf::loadView('lokasi.qrcode', compact('lokasi', 'asets'))
              ->setPaper('a4', 'portrait');

    return $pdf->stream('QR Code Aset ' . $lokasi->nama . '.pdf');
    }

}
