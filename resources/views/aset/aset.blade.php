@extends('includes.template')

@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">

            <!-- Header Section -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <h2 class="title-1 text-success">Daftar Aset</h2>
                </div>
                <div class="col-md-6 text-right">
                    <a href="{{ url('aset/tambah') }}" class="btn btn-success btn-md shadow-sm">
                        <i class="fas fa-plus"></i> Tambah Aset
                    </a>
                    <a class="btn btn-success" target="_blank" href="{{ url('aset/cetak') }}">
                        <i class="zmdi zmdi-print"></i> Cetak PDF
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

            <!-- Search Form -->
            <form action="" method="get" class="mb-3">
                <div class="input-group">
                    <input type="text" name="q" placeholder="Cari Kode Aset..."
                        value="{{ request('q') }}" class="form-control border-success shadow-sm">
                    <div class="input-group-append">
                        <button type="submit" class="btn btn-success shadow-sm">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                </div>
            </form>

            <!-- Info jumlah data -->
            <div class="mb-2 text-muted small">
                Menampilkan {{ $asets->firstItem() }}–{{ $asets->lastItem() }} dari {{ $asets->total() }} data
            </div>

            <!-- Table Section -->
            <div class="table-responsive shadow-sm rounded">
                <table class="table table-striped table-hover border text-center" style="width:100%">
                    <thead class="bg-success text-white">
                        <tr>
                            <th>No.</th>
                            <th>Aksi</th>
                            <th>Kode</th>
                            <th>QR Code</th>
                            <th>Nama</th>
                            <th>Kategori</th>
                            <th>Kondisi</th>
                            <th>Tanggal Pembelian</th>
                            <th>Nilai Aset</th>
                            <th>Gambar</th>
                            <th>Dibuat</th>
                        </tr>
                    </thead>
                    <tbody>
                        @forelse ($asets as $index => $aset)
                        <tr>
                            <td>{{ $asets->firstItem() + $index }}</td>
                            <td>
                                <a href="{{ url('aset/edit/' . $aset['id_aset']) }}" class="btn btn-info btn-sm">
                                    <i class="fas fa-edit"></i>
                                </a>
                                <a onclick="confirmation(event)" href="{{ url('aset/delete/' . $aset['id_aset']) }}"
                                    class="btn btn-danger btn-sm">
                                    <i class="fas fa-trash"></i>
                                </a>
                            </td>
                            <td>{{ $aset['kode'] }}</td>
                            <td>
                                <a href="#" class="qr-code-link">
                                    {!! QrCode::size(60)->generate($aset['qr_code']) !!}
                                </a>
                            </td>
                            <td>{{ $aset['nama_aset'] }}</td>
                            <td>{{ $aset['nama_kategori'] }}</td>
                            <td>{{ $aset['kondisi'] }}</td>
                            <td>{{ $aset['tanggal_pembelian'] }}</td>
                            <td class="text-right">{{ number_format($aset['nilai_aset'], 0, ',', '.') }}</td>
                            <td>
                                <img class="img-thumbnail" src="{{ asset('storage/' . $aset['gambar']) }}"
                                    alt="Gambar Aset" width="50px">
                            </td>
                            <td>{{ $aset['created_at'] }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="11" class="text-center text-muted py-4">
                                <i class="fas fa-box-open fa-2x mb-2 d-block"></i>
                                Tidak ada data aset ditemukan.
                            </td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <!-- Bootstrap Pagination -->
            <div class="d-flex justify-content-end mt-3">
                {{ $asets->links('pagination::bootstrap-4') }}
            </div>

        </div>
    </div>
</div>

<!-- Modal QR Code -->
<div class="modal fade" id="qrCodeModal" tabindex="-1" role="dialog" aria-labelledby="qrCodeModalLabel" aria-hidden="true">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title" id="qrCodeModalLabel">QR Code</h5>
                <button type="button" class="close text-white" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body text-center">
                <div id="qrCodeContent"></div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary shadow-sm" data-dismiss="modal">Tutup</button>
                <button type="button" class="btn btn-success shadow-sm" id="printQRCode">
                    <i class="fas fa-print"></i> Cetak
                </button>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function () {
    // Modal QR Code
    $('.qr-code-link').on('click', function (e) {
        e.preventDefault();
        var qrCodeHtml = $(this).html();
        $('#qrCodeContent').html(qrCodeHtml);
        $('#qrCodeModal').modal('show');
    });

    $('#printQRCode').on('click', function () {
        var printContent = document.getElementById('qrCodeContent').innerHTML;
        var win = window.open('', '', 'height=400,width=600');
        win.document.write('<html><head><title>Cetak QR Code</title></head><body>');
        win.document.write(printContent);
        win.document.write('</body></html>');
        win.document.close();
        win.print();
    });
});
</script>
@endsection