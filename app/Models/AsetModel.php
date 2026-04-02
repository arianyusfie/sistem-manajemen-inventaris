<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AsetModel extends Model
{
    use HasFactory;

    /**
     * Nama tabel yang digunakan oleh model.
     *
     * @var string
     */
    protected $table = 'tbl_aset';

    /**
     * Primary key dari tabel.
     *
     * @var string
     */
    protected $primaryKey = 'id_aset';

    /**
     * Apakah primary key auto increment.
     *
     * @var bool
     */
    public $incrementing = true;

    /**
     * Tipe data primary key.
     *
     * @var string
     */
    protected $keyType = 'int';

    /**
     * Kolom yang bisa diisi secara mass assignment.
     *
     * @var array
     */
    protected $fillable = [
        'kode',
        'qr_code',
        'nama_aset',
        'id_kategori',
        'nip_pegawai',
        'kondisi',
        'tanggal_pembelian',
        'nilai_aset',
        'id_lokasi',
        'detail_aset',
        'gambar',
        'aktif',
    ];

    /**
     * Kolom yang otomatis dikelola oleh Laravel.
     *
     * @var bool
     */
    public $timestamps = true;

    /**
     * Relasi ke tabel kategori (tbl_kategori)
     */
    public function kategori()
    {
        return $this->belongsTo(KategoriModel::class, 'id_kategori', 'id_kategori');
    }

    /**
     * Relasi ke tabel lokasi (tbl_lokasi)
     */
    public function lokasi()
    {
        return $this->belongsTo(LokasiModel::class, 'id_lokasi', 'id_lokasi');
    }
    public function riwayat()
    {
    return $this->hasMany(RiwayatAsetModel::class, 'id_aset', 'id_aset');
    }
}
