<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class LokasiModel extends Model
{
    use HasFactory;

    /**
     * Nama tabel yang digunakan oleh model.
     *
     * @var string
     */
    protected $table = 'tbl_lokasi_aset';

    /**
     * Primary key pada tabel.
     *
     * @var string
     */
    protected $primaryKey = 'id_lokasi';

    /**
     * Karena kolom id_lokasi bukan auto increment (hasil trigger string),
     * maka kita nonaktifkan auto increment dan ubah tipe kuncinya ke string.
     */
    public $incrementing = false;
    protected $keyType = 'string';

    /**
     * Kolom yang dapat diisi secara massal (mass assignment).
     *
     * @var array
     */
    protected $fillable = [
        'id_lokasi',
        'nama',
        'alamat',
        'aktif',
        'created_at',
        'updated_at'
    ];

    /**
     * Relasi ke tabel aset.
     * Satu lokasi memiliki banyak aset.
     */
    public function aset()
    {
        return $this->hasMany(AsetModel::class, 'id_lokasi', 'id_lokasi');
    }
}
