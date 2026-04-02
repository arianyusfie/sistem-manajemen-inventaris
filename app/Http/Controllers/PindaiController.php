<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\AsetModel;

class PindaiController extends Controller
{
    // Halaman utama pindai
    public function index()
    {
        return view('pindai'); // menampilkan halaman pindai.blade.php
    }

    // Tampilkan detail aset berdasarkan hasil scan QR code
    public function show($qr_code)
    {
        $aset = AsetModel::where('qr_code', $qr_code)->first();

        if (!$aset) {
            return response()->json(['error' => 'Aset tidak ditemukan'], 404);
        }

        // Return data aset dalam bentuk JSON untuk ditampilkan di halaman pindai
        return response()->json($aset);
    }

}
