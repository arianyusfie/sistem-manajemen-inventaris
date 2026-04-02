@extends('includes.template')

@section('content')
<div class="container">
    <h2>Daftar Aset di {{ $lokasi->nama }}</h2>
    <p><strong>Alamat:</strong> {{ $lokasi->alamat }}</p>

    <a href="{{ url('/lokasi') }}" class="btn btn-success btn-md shadow-sm mb-3">
        <i class="fas fa-arrow-left"></i> Kembali
    </a>
    <button type="button" class="btn btn-danger mb-3" data-toggle="modal" data-target="#modalPeriode">
        Cetak PDF
    </button>
    <a href="{{ route('lokasi.cetakQRCode', $lokasi->id_lokasi) }}" class="btn btn-primary mb-3">Cetak QR-CODE</a>

    <!-- Info jumlah data -->
    <div class="mb-2 text-muted small">
        Menampilkan {{ $asets->firstItem() }}–{{ $asets->lastItem() }} dari {{ $asets->total() }} aset
    </div>

    <div class="table-responsive" style="border-radius: 8px;">
        <table class="table table-bordered table-hover text-center align-middle">
            <thead class="bg-success text-white">
                <tr>
                    <th>No</th>
                    <th>Kode</th>
                    <th>Nama Aset</th>
                    <th>QR-Code</th>
                    <th>Kategori</th>
                    <th>Kondisi</th>
                    <th>Nilai (Rp)</th>
                    <th>Tanggal Pembelian</th>
                </tr>
            </thead>
            <tbody>
                @forelse($asets as $i => $aset)
                @php
                    $svgQr    = QrCode::format('svg')->size(60)->generate($aset->qr_code);
                    $qrBase64 = 'data:image/svg+xml;base64,' . base64_encode($svgQr);
                @endphp
                <tr>
                    <td>{{ $asets->firstItem() + $i }}</td>
                    <td>{{ $aset->kode }}</td>
                    <td>{{ $aset->nama_aset }}</td>
                    <td>
                        {{-- QR ditampilkan sebagai <img> dengan src base64 --}}
                        <a href="#"
                            class="btn-show-qr"
                            data-kode="{{ $aset->kode }}"
                            data-nama="{{ $aset->nama_aset }}"
                            data-qrb64="{{ $qrBase64 }}">
                            <img src="{{ $qrBase64 }}" width="60" height="60" alt="QR {{ $aset->kode }}">
                        </a>
                    </td>
                    <td>{{ $aset->kategori->nama ?? '-' }}</td>
                    <td>{{ $aset->kondisi }}</td>
                    <td>{{ number_format($aset->nilai_aset, 0, ',', '.') }}</td>
                    <td>{{ $aset->tanggal_pembelian }}</td>
                </tr>
                @empty
                <tr>
                    <td colspan="8" class="text-center text-muted py-4">
                        <i class="fas fa-box-open fa-2x mb-2 d-block"></i>
                        Belum ada aset di lokasi ini.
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

{{-- ======================================================
     MODAL QR CODE
     ====================================================== --}}
<div class="modal fade" id="qrModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-sm" role="document">
        <div class="modal-content">
            <div class="modal-header bg-success text-white">
                <h5 class="modal-title">QR Code — <span id="qrModalKode"></span></h5>
                <button type="button" class="close text-white" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body text-center py-4" id="qrModalBody">
                {{-- diisi JS --}}
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Tutup</button>
                <button type="button" class="btn btn-warning" id="btnCetakQR">
                    <i class="fas fa-print"></i> Cetak
                </button>
                <button type="button" class="btn btn-success" id="btnDownloadQR">
                    <i class="fas fa-download"></i> Download
                </button>
            </div>
        </div>
    </div>
</div>
{{-- ======================================================
     MODAL PERIODE CETAK PDF
     ====================================================== --}}
<div class="modal fade" id="modalPeriode" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-md" role="document">
        <div class="modal-content">
            <div class="modal-header bg-danger text-white">
                <h5 class="modal-title">
                    <i class="fas fa-file-pdf"></i> Cetak Laporan Aset PDF
                </h5>
                <button type="button" class="close text-white" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <form action="{{ route('lokasi.cetakPDF', $lokasi->id_lokasi) }}" method="get" target="_blank">
                <div class="modal-body">
                    <div class="form-group">
                        <label class="font-weight-bold">Semester</label>
                        <select name="semester" class="form-control">
                            <option value="Ganjil">Semester Ganjil</option>
                            <option value="Genap">Semester Genap</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label class="font-weight-bold">Tahun Ajaran</label>
                        <div class="input-group">
                            <input type="number" name="tahun_mulai" class="form-control"
                                placeholder="Contoh: 2024"
                                value="{{ date('Y') }}" min="2000" max="2099" required>
                            <div class="input-group-prepend input-group-append">
                                <span class="input-group-text">/</span>
                            </div>
                            <input type="number" name="tahun_akhir" class="form-control"
                                placeholder="Contoh: 2025"
                                value="{{ date('Y') + 1 }}" min="2000" max="2099" required>
                        </div>
                        <small class="text-muted">Contoh: 2024 / 2025</small>
                    </div>
                    <div class="form-group">
                        <label class="font-weight-bold">Tanggal Cetak</label>
                        <input type="date" name="tanggal_cetak" class="form-control"
                            value="{{ date('Y-m-d') }}" required>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-danger">
                        <i class="fas fa-print"></i> Cetak PDF
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>
{{-- iframe tersembunyi untuk print (tidak bisa diblokir Chrome) --}}
<iframe id="printFrame" style="display:none;"></iframe>

<script>
window.addEventListener("load", function () {

    var activeKode  = '';
    var activeNama  = '';
    var activeQrB64 = '';

    // ── Klik QR → buka modal ──────────────────────────────
    document.querySelectorAll('.btn-show-qr').forEach(function (el) {
        el.addEventListener('click', function (e) {
            e.preventDefault();

            activeKode  = this.dataset.kode;
            activeNama  = this.dataset.nama;
            activeQrB64 = this.dataset.qrb64;

            document.getElementById('qrModalKode').textContent = activeKode;
            document.getElementById('qrModalBody').innerHTML =
                '<img src="' + activeQrB64 + '" style="width:180px;height:180px;" alt="QR">' +
                '<p class="mt-2 mb-0 font-weight-bold">' + activeKode + '</p>' +
                '<small class="text-muted">' + activeNama + '</small>';

            // Buka modal Bootstrap 4
            $('#qrModal').modal('show');
        });
    });

    // ── Cetak via iframe (sama persis cara qrcode.blade.php) ──
    document.getElementById('btnCetakQR').addEventListener('click', function () {
        var frame = document.getElementById('printFrame');
        var doc   = frame.contentWindow.document;

        doc.open();
        doc.write(
            '<!DOCTYPE html>' +
            '<html><head><meta charset="utf-8">' +
            '<title>Cetak QR - ' + activeKode + '</title>' +
            '<style>' +
                'body { font-family: sans-serif; text-align: center; padding-top: 60px; }' +
                'img  { width: 200px; height: 200px; display: block; margin: 0 auto; }' +
                'p    { font-weight: bold; font-size: 14px; margin-top: 10px; letter-spacing: 2px; }' +
                'small{ font-size: 12px; color: #666; }' +
            '</style></head>' +
            '<body>' +
                '<img src="' + activeQrB64 + '" alt="QR ' + activeKode + '">' +
                '<p>' + activeKode + '</p>' +
                '<small>' + activeNama + '</small>' +
                '<script>window.onload = function(){ window.print(); };<\/script>' +
            '</body></html>'
        );
        doc.close();
    });

    // ── Download PNG ──────────────────────────────────────
    document.getElementById('btnDownloadQR').addEventListener('click', function () {
        if (!activeQrB64) {
            alert('QR Code tidak ditemukan.');
            return;
        }

        var img    = new Image();
        img.onload = function () {
            var canvas    = document.createElement('canvas');
            canvas.width  = 300;
            canvas.height = 300;
            var ctx       = canvas.getContext('2d');
            ctx.fillStyle = '#ffffff';
            ctx.fillRect(0, 0, 300, 300);
            ctx.drawImage(img, 0, 0, 300, 300);

            var link      = document.createElement('a');
            link.download = 'QR-' + activeKode + '.png';
            link.href     = canvas.toDataURL('image/png');
            link.click();
        };
        img.src = activeQrB64;
    });

});
</script>
@endsection