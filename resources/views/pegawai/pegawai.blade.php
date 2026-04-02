@extends('includes.template')

@section('content')
    <div class="main-content">
        <div class="section__content section__content--p30">
            <div class="container-fluid">

                <!-- Header Section -->
                <div class="row mb-3">
                    <div class="col-md-12">
                        <div class="d-flex justify-content-between align-items-center">
                            <h2 class="title-1 text-success">Manajemen User</h2>
                            <a href="{{ url('pegawai/tambah') }}" class="btn btn-success btn-md">
                                <i class="fas fa-user-plus"></i> Tambah User
                            </a>
                        </div>
                        <hr>
                    </div>
                </div>

                <!-- Form Pencarian -->
                <form action="" method="get" class="mb-4">
                    <div class="form-row align-items-center">
                        <div class="col-md-4">
                            <input type="text" id="q" name="q" placeholder="Cari Nama User..." 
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
                                        <th>Status</th>
                                        <th>No.</th>
                                        <th>NIP</th>
                                        <th>Nama</th>
                                        <th>Jenis Kelamin</th>
                                        <th>No. Telepon</th>
                                        <th>Dibuat</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    @php $no = 1; @endphp
                                    @foreach ($pegawais as $pegawai)
                                        <tr class="text-center">
                                            <td>
                                                <a href="{{ url('pegawai/edit/' . $pegawai['nip_pegawai']) }}"
                                                    class="btn btn-info btn-sm shadow-sm">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                @if (session('userdata')['nip_pegawai'] != $pegawai['nip_pegawai'])
                                                    <a onclick="confirmation(event)"
                                                        href="{{ url('pegawai/delete/' . $pegawai['nip_pegawai']) }}"
                                                        class="btn btn-danger btn-sm shadow-sm">
                                                        <i class="fas fa-trash-alt"></i>
                                                    </a>
                                                @endif
                                            </td>
                                            <td><span class="badge badge-success">{{ $pegawai['status'] }}</span></td>
                                            <td>{{ $no++ }}</td>
                                            <td>{{ $pegawai['nip_pegawai'] }}</td>
                                            <td>{{ $pegawai['nama_pegawai'] }}</td>
                                            <td>{{ $pegawai['jenis_kelamin'] }}</td>
                                            <td>{{ $pegawai['no_telepon'] }}</td>
                                            <td>{{ $pegawai['created_at'] }}</td>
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
