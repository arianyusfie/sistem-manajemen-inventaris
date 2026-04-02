@extends('includes.template')

@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">

            <!-- Header Section -->
            <div class="row mb-3">
                <div class="col-md-12 d-flex justify-content-between align-items-center">
                    <a href="{{ url('/lokasi') }}" class="btn btn-success btn-md shadow-sm">
                        <i class="fas fa-arrow-left"></i> Kembali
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

            <!-- Form -->
            <div class="row justify-content-center">
                <div class="col-lg-8">
                    <div class="card shadow-sm rounded">
                        <div class="card-header bg-success text-white text-center">
                            <h4 class="mb-0"><strong>Form Tambah Lokasi</strong></h4>
                        </div>
                        <form action="{{ url('lokasi/tambah') }}" method="post" enctype="multipart/form-data">
                            @csrf
                            <div class="card-body">

                                <!-- Nama Lokasi -->
                                <div class="form-group">
                                    <label for="nama" class="font-weight-bold">Nama Lokasi</label>
                                    <input type="text" id="nama" name="nama" value="{{ old('nama') }}" 
                                        placeholder="Masukkan Nama Lokasi" class="form-control border-success shadow-sm" required>
                                </div>

                                <!-- Alamat Lokasi -->
                                <div class="form-group">
                                    <label for="alamat" class="font-weight-bold">Alamat</label>
                                    <textarea id="alamat" name="alamat" placeholder="Masukkan Alamat" 
                                        class="form-control border-success shadow-sm" required>{{ old('alamat') }}</textarea>
                                </div>

                            </div>

                            <!-- Submit Button -->
                            <div class="card-footer text-center">
                                <button type="submit" class="btn btn-success btn-md shadow-sm">
                                    <i class="fas fa-plus-circle"></i> Tambah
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
