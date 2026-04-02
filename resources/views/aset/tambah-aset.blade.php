@extends('includes.template')
@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            
            <!-- Header Section -->
            <div class="row mb-3">
                <div class="col-md-12 d-flex justify-content-between align-items-center">
                    <h2 class="title-1 text-success">Tambah Aset</h2>
                    <a href="{{ url('aset') }}" class="btn btn-success btn-md shadow-sm">
                        <i class="fa fa-arrow-left"></i> Kembali
                    </a>
                </div>
                <hr>
            </div>
            
            <!-- Alert Messages -->
            @if (session('error'))
                <div class="alert alert-danger">{{ session('error') }}</div>
            @endif
            @if (session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
            @endif
            
            @php
                $id_kategori = old('id_kategori');
                $id_lokasi = old('id_lokasi');
            @endphp
            
            <!-- Form Section -->
            <div class="card shadow-sm">
                <div class="card-body">
                    <form action="{{ url('aset/tambah') }}" method="post" enctype="multipart/form-data">
                        @csrf
                        
                        <div class="row">
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="kode">Kode Aset</label>
                                    <input type="text" id="kode" name="kode" 
                                        value="{{ old('kode') }}" 
                                        placeholder="Kode Aset" 
                                        class="form-control" 
                                        readonly>
                                </div>
                                <div class="form-group">
                                    <label for="nama">Nama Aset</label>
                                    <input type="text" required id="nama" name="nama" value="{{ old('nama_aset') }}" 
                                        placeholder="Nama Aset" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="id_kategori">Kategori</label>
                                    <select name="id_kategori" required id="id_kategori" class="form-control">
                                        <option value="" disabled>Pilih Kategori</option>
                                        @foreach ($kategoris as $kategori)
                                            <option value="{{ $kategori['id_kategori'] }}" 
                                                {{ $id_kategori == $kategori['id_kategori'] ? 'selected' : '' }}>
                                                {{ $kategori['nama'] }}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="tanggal_pembelian">Tanggal Pembelian</label>
                                    <input type="date" required id="tanggal_pembelian" name="tanggal_pembelian" 
                                        value="{{ old('tanggal_pembelian') }}" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="nilai_aset">Nilai Aset</label>
                                    <input type="number" required id="nilai_aset" name="nilai_aset" value="{{ old('nilai_aset') }}" 
                                        placeholder="Nilai Aset" class="form-control">
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="lokasi_aset">Lokasi Aset</label>
                                    <select name="lokasi_aset" required id="lokasi_aset" class="form-control">
                                        <option value="" disabled>Pilih Lokasi</option>
                                        @foreach ($lokasis as $lokasi)
                                            <option value="{{ $lokasi['id_lokasi'] }}" 
                                                {{ $id_lokasi == $lokasi['id_lokasi'] ? 'selected' : '' }}>
                                                {{ $lokasi['nama'] }}</option>
                                        @endforeach
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="detail_aset">Keterangan Aset</label>
                                    <textarea required id="detail_aset" name="detail_aset" placeholder="Detail Aset" 
                                        class="form-control">{{ old('detail_aset') }}</textarea>
                                </div>
                                <div class="form-group">
                                    <label for="gambar">Gambar</label>
                                    <input type="file" id="gambar" name="gambar" class="form-control">
                                </div>
                                <div class="form-group">
                                    <label for="kondisi">Kondisi</label>
                                    <select name="kondisi" required id="kondisi" class="form-control">
                                        <option value="" disabled>Pilih Kondisi</option>
                                        @foreach ($kondisis as $kond)
                                            <option value="{{ $kond }}">{{ $kond }}</option>
                                        @endforeach
                                    </select>
                                </div>
                            </div>
                        </div>
                        
                        <div class="text-center mt-3">
                            <button type="submit" class="btn btn-success btn-md shadow-sm">
                                <i class="fa fa-check"></i> Simpan Aset
                            </button>
                        </div>
                    </form>
                </div>
            </div>
            
        </div>
    </div>
</div>
@endsection