<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\RiwayatAsetModel;
use Barryvdh\DomPDF\Facade\Pdf;

class RiwayatController extends Controller
{
    public function index(Request $request)
    {
        $q       = $request->get('q');
        $field   = $request->get('field');
        $dari    = $request->get('dari');
        $sampai  = $request->get('sampai');

        $query = RiwayatAsetModel::query();

        if ($q) {
            $query->where(function ($q2) use ($q) {
                $q2->where('kode_aset', 'like', "%{$q}%")
                   ->orWhere('nama_aset', 'like', "%{$q}%");
            });
        }

        if ($field) {
            $query->where('field_diubah', $field);
        }

        if ($dari) {
            $query->whereDate('created_at', '>=', $dari);
        }

        if ($sampai) {
            $query->whereDate('created_at', '<=', $sampai);
        }

        $riwayats = $query->orderByDesc('created_at')
                          ->paginate(15)
                          ->withQueryString();

        return view('index', [
            'page'     => 'riwayat.riwayat',
            'riwayats' => $riwayats,
        ]);
    }

    public function cetakPDF(Request $request)
    {
        $q      = $request->get('q');
        $field  = $request->get('field');
        $dari   = $request->get('dari');
        $sampai = $request->get('sampai');

        $query = RiwayatAsetModel::query();

        if ($q) {
            $query->where(function ($q2) use ($q) {
                $q2->where('kode_aset', 'like', "%{$q}%")
                   ->orWhere('nama_aset', 'like', "%{$q}%");
            });
        }

        if ($field) {
            $query->where('field_diubah', $field);
        }

        if ($dari) {
            $query->whereDate('created_at', '>=', $dari);
        }

        if ($sampai) {
            $query->whereDate('created_at', '<=', $sampai);
        }

        $riwayats    = $query->orderByDesc('created_at')->get();
        $dicetak_at  = now()->format('d/m/Y H:i:s');
        $filter_info = [
            'q'      => $q,
            'field'  => $field,
            'dari'   => $dari,
            'sampai' => $sampai,
        ];

        $pdf = Pdf::loadView('riwayat.cetak', compact('riwayats', 'dicetak_at', 'filter_info'))
                  ->setPaper('a4', 'landscape');

        return $pdf->stream('Riwayat_Aset_' . now()->format('Ymd_His') . '.pdf');
    }
}