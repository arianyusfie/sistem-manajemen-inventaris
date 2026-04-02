<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateTblLokasiAsetTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('tbl_lokasi_aset', function (Blueprint $table) {
            $table->integer('id_lokasi', true);
            $table->string('nama');
            $table->string('alamat');
            $table->enum('aktif', ['y', 't']);
            $table->timestamp('created_at')->useCurrentOnUpdate()->useCurrent();
            // Perbaikan pada updated_at agar bisa di-update otomatis
            $table->timestamp('updated_at')->useCurrentOnUpdate()->useCurrent();
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('tbl_lokasi_aset');
    }
}
