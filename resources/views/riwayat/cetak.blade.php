<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>Riwayat Perubahan Aset</title>
    <style>
        body        { font-family: sans-serif; font-size: 11px; margin: 20px; }
        h2          { text-align: center; margin-bottom: 4px; font-size: 14px; }
        .sub        { text-align: center; font-size: 10px; color: #555; margin-bottom: 16px; }
        table       { width: 100%; border-collapse: collapse; }
        th, td      { border: 1px solid #aaa; padding: 5px 7px; text-align: center; }
        thead       { background-color: #28a745; color: #fff; }
        tr:nth-child(even) { background-color: #f2f2f2; }
        .lama       { color: #c0392b; }
        .baru       { color: #27ae60; font-weight: bold; }
        .footer     { margin-top: 16px; font-size: 10px; color: #777; text-align: right; }
        .badge-kondisi    { background: #ffc107; padding: 2px 6px; border-radius: 4px; }
        .badge-lokasi     { background: #17a2b8; color:#fff; padding: 2px 6px; border-radius: 4px; }
        .badge-keterangan { background: #6c757d; color:#fff; padding: 2px 6px; border-radius: 4px; }
    </style>
</head>
<body>
    <h2>Laporan Riwayat Perubahan Aset</h2>
    <div class="sub">
        @if($filter_info['dari'] || $filter_info['sampai'])
            Periode:
            {{ $filter_info['dari']   ? \Carbon\Carbon::parse($filter_info['dari'])->format('d/m/Y')   : '-' }}
            s/d
            {{ $filter_info['sampai'] ? \Carbon\Carbon::parse($filter_info['sampai'])->format('d/m/Y') : '-' }}
            &nbsp;|&nbsp;
        @endif
        @if($filter_info['field'])
            Filter: {{ $filter_info['field'] }} &nbsp;|&nbsp;
        @endif
        Total {{ $riwayats->count() }} data &nbsp;|&nbsp; Dicetak pada: {{ $dicetak_at }}
    </div>

    <table>
        <thead>
            <tr>
                <th>No</th>
                <th>Tanggal Perubahan</th>
                <th>Kode Aset</th>
                <th>Nama Aset</th>
                <th>Field Diubah</th>
                <th>Nilai Lama</th>
                <th>Nilai Baru</th>
                <th>Diubah Oleh</th>
            </tr>
        </thead>
        <tbody>
            @forelse ($riwayats as $i => $r)
            <tr>
                <td>{{ $i + 1 }}</td>
                <td>{{ \Carbon\Carbon::parse($r->created_at)->format('d/m/Y H:i') }}</td>
                <td>{{ $r->kode_aset }}</td>
                <td>{{ $r->nama_aset }}</td>
                <td>
                    @php
                        $cls = match($r->field_diubah) {
                            'Kondisi'    => 'badge-kondisi',
                            'Lokasi'     => 'badge-lokasi',
                            default      => 'badge-keterangan',
                        };
                    @endphp
                    <span class="{{ $cls }}">{{ $r->field_diubah }}</span>
                </td>
                <td class="lama">{{ $r->nilai_lama ?? '-' }}</td>
                <td class="baru">{{ $r->nilai_baru ?? '-' }}</td>
                <td>{{ $r->diubah_oleh ?? '-' }}</td>
            </tr>
            @empty
            <tr>
                <td colspan="8" style="text-align:center;">Tidak ada data riwayat.</td>
            </tr>
            @endforelse
        </tbody>
    </table>

    <div class="footer">
        
    </div>
</body>
</html>