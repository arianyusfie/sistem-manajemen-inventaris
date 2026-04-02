@extends('includes.template')

@section('content')
    <div class="main-content">
        <div class="section__content section__content--p30">
            <div class="container-fluid">

                <!-- Header Section -->
                <div class="row mb-3">
                    <div class="col-md-12">
                        <div class="d-flex justify-content-between align-items-center">
                            <h2 class="title-1 text-success">Manajemen Lokasi</h2>
                            <a href="{{ url('lokasi/tambah') }}" class="btn btn-success btn-md">
                                <i class="fas fa-plus"></i> Tambah Lokasi
                            </a>
                        </div>
                        <hr>
                    </div>
                </div>

                <!-- Form Pencarian -->
                <form action="" method="get" class="mb-4">
                    <div class="form-row align-items-center">
                        <div class="col-md-4">
                            <input type="text" id="q" name="q" placeholder="Cari Nama Lokasi..." 
                                value="{{ request('q') }}" class="form-control shadow-sm">
                        </div>
                        <div class="col-auto">
                            <button type="submit" class="btn btn-success shadow-sm">
                                <i class="fas fa-search"></i>
                            </button>
                        </div>
                    </div>
                </form>

                <!-- Alert Messages -->
                @if (session('error'))
                    <div class="alert alert-danger">{{ session('error') }}</div>
                @endif
                @if (session('success'))
                    <div class="alert alert-success">{{ session('success') }}</div>
                @endif

                <!-- Table -->
                <div class="row">
                    <div class="col-lg-12">
                        <div class="table-responsive shadow-sm rounded">
                            <table class="table table-bordered table-hover">
                                <thead class="bg-success text-white">
                                    <tr class="text-center">
                                        <th>Aksi</th>
                                        <th>No.</th>
                                        <th>Nama</th>
                                        <th>Alamat</th>
                                        <th>Dibuat</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php $no = 1; @endphp
                                    @foreach ($lokasis as $lokasi)
                                        <tr class="text-center">
                                            <td>
                                                <a href="{{ url('lokasi/edit/' . $lokasi['id_lokasi']) }}" 
                                                    class="btn btn-info btn-sm shadow-sm">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a onclick="confirmation(event)" 
                                                    href="{{ url('lokasi/delete/' . $lokasi['id_lokasi']) }}" 
                                                    class="btn btn-danger btn-sm shadow-sm">
                                                    <i class="fas fa-trash-alt"></i>
                                                </a>
                                            </td>
                                            <td>{{ $no++ }}</td>
                                            <td>
                                                <a href="{{ route('lokasi.detail', $lokasi->id_lokasi) }}" class="fw-bold text-primary">
                                                    {{ $lokasi->nama }}
                                                </a>
                                            </td>
                                             <td>{{ $lokasi->alamat }}</td>
                                            <td>{{ $lokasi['created_at'] }}</td>
                                        </tr>
                                    @endforeach
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

            </div>
        </div>
    </div>
@endsection
