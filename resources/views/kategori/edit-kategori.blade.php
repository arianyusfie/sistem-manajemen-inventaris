@extends('includes.template')

@section('content')
    <div class="main-content">
        <div class="section__content section__content--p30">
            <div class="container-fluid">

                <!-- Header & Back Button -->
                <div class="row mb-3">
                    <div class="col-md-12">
                        <div class="d-flex justify-content-between align-items-center">
                            <a href="{{ url('/kategori') }}" class="btn btn-success btn-md">
                                <i class="fas fa-arrow-left"></i> Kembali
                            </a>
                        </div>
                        <hr>
                    </div>
                </div>

                <!-- Alert Messages -->
                @if (session('error'))
                    <div class="alert alert-danger">{{ session('error') }}</div>
                @endif
                @if (session('success'))
                    <div class="alert alert-success">{{ session('success') }}</div>
                @endif

                <!-- Form Edit Kategori -->
                <div class="row">
                    <div class="col-lg-8 mx-auto">
                        <div class="card shadow-sm rounded border-success">
                            <div class="card-header bg-success text-white text-center">
                                <h4><strong>Form Edit Kategori</strong></h4>
                            </div>
                            <form action="{{ url('kategori/edit/' . $kategori->id_kategori) }}" method="post" enctype="multipart/form-data">
                                @csrf
                                <div class="card-body">
                                    <div class="form-group">
                                        <label for="nama" class="font-weight-bold">Nama Kategori</label>
                                        <input type="text" required id="nama" name="nama" value="{{ $kategori->nama }}"
                                            placeholder="Nama Kategori" class="form-control shadow-sm">
                                    </div>
                                </div>
                                <div class="card-footer text-center">
                                    <button type="submit" class="btn btn-success btn-md shadow-sm">
                                        <i class="fas fa-save"></i> Update
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
@endsection
