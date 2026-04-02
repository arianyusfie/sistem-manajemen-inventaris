<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8">
    <title>QR Code Aset - {{ $lokasi->nama }}</title>
    <style>
        body {
            font-family: sans-serif;
            font-size: 12px;
            margin: 20px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        td {
            border: 1px solid #ccc;
            border-radius: 6px;
            padding: 10px;
            text-align: center;
            width: 20%; /* 4 kolom per baris */
            height: 100px;
            vertical-align: top;
        }
        img {
            width: 100px;
            height: 100px;
            display: block;
            margin: 0 auto;
        }
        p {
            margin-top: 6px;
            font-weight: bold;
            font-size: 11px;
            word-wrap: break-word;
        }
        @media print {
            td {
                page-break-inside: avoid;
            }
        }
    </style>
</head>
<body>
    <h2>QR Code Aset - {{ $lokasi->nama }}</h2>

    <table>
        <tr>
        @php $count = 0; @endphp
        @foreach($asets as $aset)
            <td>
                <img src="{{ $aset->qr_image }}" alt="QR {{ $aset->nama_aset }}">
                <p>{{ $aset->kode }}</p>
            </td>
            @php $count++; @endphp
            @if($count % 5 == 0)
                </tr><tr>
            @endif
        @endforeach
        </tr>
    </table>
</body>
</html>
