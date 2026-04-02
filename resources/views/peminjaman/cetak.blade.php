<!DOCTYPE html>
<html lang="id">

<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link href="{{ asset('backend/') }}/img/logo/logosa.png" rel="icon">
    <title>Cetak Laporan Peminjaman</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css">
    
    <style>
        body {
            font-family: Arial, sans-serif;
            font-size: 14px;
            color: #333;
        }
        .table th, .table td {
            vertical-align: middle;
            text-align: center;
            font-size: 12px;
            padding: 6px;
        }
        .table thead th {
            background-color: #f8f9fa;
            border-top: 2px solid #000;
            border-bottom: 2px solid #000;
        }
        .logo {
            width: 80px;
            margin-bottom: 10px;
        }
        .title {
            font-size: 18px;
            font-weight: bold;
        }
        .text-small {
            font-size: 12px;
        }
        @media print {
            .table th, .table td {
                border: 1px solid #000 !important;
            }
            .no-print {
                display: none;
            }
        }
    </style>
</head>

<body>

    <div class="container mt-4">
        <div class="text-center">
            <img src="{{ asset('backend/img/logo/logosa.png') }}" class="logo" alt="Logo">
            <h1 class="title">Laporan Peminjaman Inventaris</h1>
            <p class="text-medium">SMK Syafi'i Akrom Kota Pekalongan</p>
        </div>

        <table class="table table-bordered table-striped mt-3">
            <thead>
                <tr>
                    <th>No.</th>
                    <th>QR Code</th>
                    <th>Nama Aset</th>
                    <th>Kategori</th>
                    <th>Gambar</th>
                    <th>Peminjam</th>
                    <th>Tanggal Peminjaman</th>
                    <th>Deadline</th>
                    <th>Pengembalian</th>
                    <th>Lokasi</th>
                    <th>Keperluan</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                @php $no = 1; @endphp
                @foreach ($asets as $aset)
                <tr>
                    <td>{{ $no++ }}</td>
                    <td>{!! QrCode::size(60)->generate($aset['qr_code']) !!}</td>
                    <td>{{ $aset['nama_aset'] }}</td>
                    <td>{{ $aset['nama_kategori'] }}</td>
                    <td>
                        @if ($aset['gambar'])
                        <img src="{{ asset('storage/' . $aset['gambar']) }}" class="img-thumbnail" width="50">
                        @endif
                    </td>
                    <td>{{ $aset['nama_pegawai'] }}</td>
                    <td>{{ $aset['tanggal_peminjaman'] }}</td>
                    <td>{{ $aset['deadline_pengembalian'] }}</td>
                    <td>{{ $aset['tanggal_pengembalian'] }}</td>
                    <td>{{ $aset['nama_lokasi'] }}</td>
                    <td>{{ $aset['keperluan'] }}</td>
                    <td><span class="badge badge-info">{{ $aset['status_peminjaman'] }}</span></td>
                </tr>
                @endforeach
            </tbody>
        </table>

        <div class="text-right mt-4">
            <button class="btn btn-danger no-print" onclick="window.print()">
                <i class="fa fa-print"></i> Cetak Laporan
            </button>
        </div>
    </div>

</body>
</html>
