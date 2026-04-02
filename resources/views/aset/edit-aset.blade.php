@extends('includes.template')
@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            <div class="row">
                <div class="col-12 mb-3 d-flex justify-content-between">
                    <a class="btn btn-success btn-md btn-add" href="{{ url('/aset') }}">
                        <i class="fa fa-arrow-left"></i> Kembali
                    </a>
                </div>
                <div class="col-lg-12">
                    <div class="card shadow-sm">
                        <div class="card-header text-center bg-success text-white">
                            <h3><strong>Edit Aset</strong></h3>
                        </div>
                        <div class="card-body">
                            @if (session('error'))
                                <div class="alert alert-danger">
                                    {{ session('error') }}
                                </div>
                            @endif
                            @if (session('success'))
                                <div class="alert alert-success">
                                    {{ session('success') }}
                                </div>
                            @endif
                            @php
                                $id_kategori = $aset->id_kategori;
                                $id_lokasi = $aset->id_lokasi;
                            @endphp
                            <form action="{{url('aset/edit/'.$aset->id_aset)}}" method="post" enctype="multipart/form-data" class="form-horizontal">
                                @csrf
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="kode">Kode Aset</label>
                                            <input type="text" required id="kode" name="kode" value="{{$aset->kode}}" placeholder="Kode Aset" class="form-control">
                                        </div>
                                        <div class="form-group">
                                            <label for="nama">Nama Aset</label>
                                            <input type="text" required id="nama" name="nama" value="{{$aset->nama_aset}}" placeholder="Nama Aset" class="form-control">
                                        </div>
                                        <div class="form-group">
                                            <label for="id_kategori">Kategori</label>
                                            <select name="id_kategori" required id="id_kategori" class="form-control">
                                                <option value="" disabled>Pilih Kategori</option>
                                                @foreach($kategoris as $kategori)
                                                    <option value="{{$kategori['id_kategori']}}" {{ $id_kategori == $kategori['id_kategori'] ? "selected" : "" }}>{{$kategori['nama']}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label for="tanggal_pembelian">Tanggal Pembelian</label>
                                            <input type="date" required id="tanggal_pembelian" name="tanggal_pembelian" value="{{$aset->tanggal_pembelian}}" class="form-control">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label for="nilai_aset">Nilai Aset</label>
                                            <input type="number" required id="nilai_aset" name="nilai_aset" value="{{$aset->nilai_aset}}" placeholder="Nilai Aset" class="form-control">
                                        </div>
                                        <div class="form-group">
                                            <label for="lokasi_aset">Lokasi Aset</label>
                                            <select name="lokasi_aset" required id="lokasi_aset" class="form-control">
                                                {{-- <option value="" disabled>Pilih Lokasi</option> --}}
                                                @foreach($lokasis as $lokasi)
                                                    <option value="{{$lokasi['id_lokasi']}}" {{ $id_lokasi == $lokasi['id_lokasi'] ? "selected" : "" }}>{{$lokasi['nama']}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label for="detail_aset">Keterangan Aset</label>
                                            <textarea required id="detail_aset" name="detail_aset" placeholder="Detail Aset" class="form-control">{{$aset->detail_aset}}</textarea>
                                        </div>
                                        <div class="form-group">
                                            <label for="gambar">Gambar</label>
                                            @if($aset->gambar)
                                                <img class="img-thumbnail mb-2" src="{{asset('storage/'.$aset->gambar)}}" alt="Gambar Aset" width="100px">
                                            @endif
                                            <input type="file" id="gambar" name="gambar" class="form-control">
                                        </div>
                                        <div class="form-group">
                                            <label for="kondisi">Kondisi</label>
                                            <select name="kondisi" required id="kondisi" class="form-control">
                                                {{-- <option value="" disabled>Pilih Kondisi</option> --}}
                                                @foreach($kondisis as $kond)
                                                    <option value="{{$kond}}" {{ $kond == $aset['kondisi'] ? "selected" : "" }}>{{$kond}}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                </div>
                                <div class="card-footer text-center">
                                    <button type="submit" class="btn btn-success btn-md">
                                        <i class="fa fa-check-circle"></i> Update
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
