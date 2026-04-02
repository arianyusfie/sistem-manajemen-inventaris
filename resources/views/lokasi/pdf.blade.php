<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Data Aset {{ $lokasi->nama }}</title>
    <style>
        body { font-family: sans-serif; font-size: 12px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #000; padding: 6px; text-align: left; }
        th { background: #61fc61ff; }
        h2, p { margin: 0; padding: 0; }
    </style>
</head>
<body>
    <h2>Data Aset di {{ $lokasi->nama }}</h2>
<table style="width:100%; margin-bottom: 5px; font-size: 11px;">
    <tr>
        <td width="50%">
            <table>
                <tr>
                    <td width="130px"><strong>Lokasi</strong></td>
                    <td>: {{ $lokasi->nama }}</td>
                </tr>
                <tr>
                    <td><strong>Alamat</strong></td>
                    <td>: {{ $lokasi->alamat }}</td>
                </tr>
                <tr>
                    <td><strong>Semester</strong></td>
                    <td>: {{ $semester }}</td>
                </tr>
                <tr>
                    <td><strong>Tahun Ajaran</strong></td>
                    <td>: {{ $tahunAjaran }}</td>
                </tr>
            </table>
        </td>
        <td width="50%" style="text-align: right; vertical-align: top;">
            <table style="margin-left: auto;">
                <tr>
                    <td><strong>Tanggal Cetak</strong></td>
                    <td>: {{ \Carbon\Carbon::parse($tanggalCetak)->translatedFormat('d/m/y') }}</td>
                </tr>
                <tr>
                    <td><strong>Total Aset</strong></td>
                    <td>: {{ $asets->count() }} aset</td>
                </tr>
            </table>
        </td>
    </tr>
</table>
    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Kode</th>
                <th>QR-Code</th>
                <th>Nama Aset</th>
                <th>Kategori</th>
                <th>Kondisi</th>
                <th>Nilai</th>
                <th>Tanggal Pembelian</th>
            </tr>
        </thead>
        <tbody>
            @foreach($lokasi->aset as $no => $aset)
            <tr>
                <td>{{ $no+1 }}</td>
                <td>{{ $aset->kode }}</td>
                <td><img src="{{ $aset->qr_image }}" width="60"></td>
                <td>{{ $aset->nama_aset }}</td>
                <td>{{ $aset->kategori->nama ?? '-' }}</td>
                <td>{{ $aset->kondisi }}</td>
                <td>Rp {{ number_format($aset->nilai_aset, 0, ',', '.') }}</td>
                <td>{{ $aset->tanggal_pembelian }}</td>
            </tr>
            @endforeach
        </tbody>
    </table>
</body>
</html>
