@extends('includes.template')

@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            
            <!-- Header Section -->
            <div class="row mb-3">
                <div class="col-md-12 d-flex justify-content-between align-items-center">
                    <a class="btn btn-success btn-md shadow-sm" href="{{ url('/pegawai') }}">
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

            @php
                $status = $pegawai->status;
                $jk = $pegawai->jenis_kelamin;
            @endphp

            <div class="row">
                <div class="col-lg-12">
                    <div class="card shadow-sm">
                        <div class="card-header bg-success text-white text-center">
                            <h3><strong>Edit Data User</strong></h3>
                        </div>

                        <form action="{{url('pegawai/edit/'.$pegawai->nip_pegawai)}}" method="post" enctype="multipart/form-data" class="p-4">
                            @csrf
                            
                            <div class="form-group">
                                <label for="nip_pegawai"><strong>NIP</strong></label>
                                <input type="text" id="nip_pegawai" name="nip_pegawai" value="{{$pegawai->nip_pegawai}}" class="form-control shadow-sm" readonly>
                            </div>

                            <div class="form-group">
                                <label for="nama_pegawai"><strong>Nama User</strong></label>
                                <input type="text" id="nama_pegawai" name="nama_pegawai" value="{{$pegawai->nama_pegawai}}" class="form-control shadow-sm" required>
                            </div>

                            <div class="form-group">
                                <label for="no_telepon"><strong>No. Telepon</strong></label>
                                <input type="number" id="no_telepon" name="no_telepon" value="{{$pegawai->no_telepon}}" class="form-control shadow-sm" required>
                            </div>

                            <div class="form-group">
                                <label><strong>Jenis Kelamin</strong></label>
                                <div class="d-flex">
                                    <div class="form-check mr-3">
                                        <input type="radio" id="jk_l" name="jk" value="Laki-laki" class="form-check-input" {{ $jk == "Laki-laki" ? "checked" : "" }} required>
                                        <label for="jk_l" class="form-check-label">Laki-laki</label>
                                    </div>
                                    <div class="form-check">
                                        <input type="radio" id="jk_p" name="jk" value="Perempuan" class="form-check-input" {{ $jk == "Perempuan" ? "checked" : "" }} required>
                                        <label for="jk_p" class="form-check-label">Perempuan</label>
                                    </div>
                                </div>
                            </div>

                            @if(session('userdata')['status'] == 'ADMIN')
                            <div class="form-group">
                                <label><strong>Status</strong></label>
                                <div class="d-flex">
                                    <div class="form-check mr-3">
                                        <input type="radio" id="status_a" name="status" value="ADMIN" class="form-check-input" {{ $status == "ADMIN" ? "checked" : "" }} required>
                                        <label for="status_a" class="form-check-label">ADMIN</label>
                                    </div>
                                    <div class="form-check">
                                        <input type="radio" id="status_u" name="status" value="USER" class="form-check-input" {{ $status == "USER" ? "checked" : "" }} required>
                                        <label for="status_u" class="form-check-label">USER</label>
                                    </div>
                                </div>
                            </div>
                            @endif

                            <hr>

                            <div class="form-group">
                                <label for="username"><strong>Username</strong></label>
                                <input type="text" id="username" name="username" value="{{$pegawai->username}}" class="form-control shadow-sm" readonly>
                            </div>

                            <div class="form-group">
                                <label for="password"><strong>Password</strong></label>
                                <input type="password" id="password" name="password" class="form-control shadow-sm" placeholder="Kosongkan jika tidak ingin mengubah password">
                            </div>

                            <div class="text-center">
                                <button type="submit" class="btn btn-success btn-lg shadow-sm">
                                    <i class="fas fa-save"></i> Simpan Perubahan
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
