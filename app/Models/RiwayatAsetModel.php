<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class RiwayatAsetModel extends Model
{
    protected $table    = 'tbl_riwayat_aset';
    protected $fillable = [
        'id_aset',
        'kode_aset',
        'nama_aset',
        'field_diubah',
        'nilai_lama',
        'nilai_baru',
        'diubah_oleh',
    ];

    public function aset()
    {
        return $this->belongsTo(AsetModel::class, 'id_aset', 'id_aset');
    }
}