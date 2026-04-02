@extends('includes.template')

@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            <div class="row m-t-25" style="min-height: 500px;">
                <div class="col-lg-12">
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
                    <div class="table-responsive table--no-card m-b-30 mt-3">
                        <h3>RIWAYAT PEMINJAMAN ASET</h3>
                        <table class="table table-bordered table-earning">
                            <thead class="thead-light">
                                <tr class="text-center">
                                    <th>No.</th>
                                    <th>QR Code</th>
                                    <th>Nama</th>
                                    <th>Kategori</th>
                                    <th>Tanggal Peminjaman</th>
                                    <th>Deadline Pengembalian</th>
                                    <th>Tanggal Pengembalian</th>
                                </tr>
                            </thead>
                            <tbody>
                                @php
                                $no = 1;
                                @endphp
                                @foreach ($asets as $peminjam)
                                <tr class="text-center">
                                    <td>{{ $no++ }}</td>
                                    <td>{!! QrCode::size(70)->generate($peminjam['qr_code']) !!}</td></td>
                                    <td>{{ $peminjam['nama_aset'] }}</td>
                                    <td>{{ $peminjam['nama_kategori'] }}</td>
                                    <td>{{ $peminjam['tanggal_peminjaman'] }}</td>
                                    <td>{{ $peminjam['deadline_pengembalian'] }}</td>
                                    <td>{{ $peminjam['tanggal_pengembalian'] }}</td>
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
