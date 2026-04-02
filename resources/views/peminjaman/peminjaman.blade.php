@extends('includes.template')
@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            <h2 class="title-1 text-success">Peminjaman</h2>
            <hr>

            <div class="row align-items-center mb-3">
                <div class="col-md-4 mb-3">
                    <div id="reader" style="width:100%;"></div>
                </div>
                <div class="col-md-8">
                    <form action="" method="get" id="form-search">
                        <div class="input-group">
                            <input type="text" id="q" name="q" placeholder="Cari Kode Aset..."
                                value="{{ request('q') }}" class="form-control shadow-sm">
                            <div class="input-group-append">
                                <button type="submit" class="btn btn-success shadow-sm">
                                    <i class="fas fa-search"></i>
                                </button>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
            <hr>

            @if (session('error'))
                <div class="alert alert-danger">{{ session('error') }}</div>
            @endif
            @if (session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
            @endif

            <!-- Table -->
            <div class="table-responsive mt-3">
                <table class="table table-bordered table-striped text-center">
                    <thead class="bg-success text-white">
                        <tr>
                            <th>Status</th>
                            <th>QR Code</th>
                            <th>Nama Aset</th>
                            <th>Gambar</th>
                            <th>Kategori</th>
                            <th>Lokasi</th>
                            @if (session('userdata')['status'] == 'ADMIN')
                                <th>Nilai Aset</th>
                            @endif
                        </tr>
                    </thead>
                    <tbody>
                        @forelse ($asets as $aset)
                        @php
                            $svgQr    = QrCode::format('svg')->size(50)->generate($aset->qr_code);
                            $qrBase64 = 'data:image/svg+xml;base64,' . base64_encode($svgQr);
                        @endphp
                        <tr class="align-middle">
                            <td>
                                @if ($aset->status_peminjaman)
                                    <div class="alert alert-success p-1 m-0">
                                        {{ $aset->status_peminjaman }}
                                    </div>
                                @elseif ($aset->status_peminjaman_pegawai)
                                    <div class="alert alert-warning text-dark p-1 m-0">
                                        Aset Sedang Dipinjam
                                    </div>
                                @else
                                    <button type="button"
                                        data-id="{{ $aset->id_aset }}"
                                        data-nama="{{ $aset->nama_aset }}"
                                        class="btn btn-sm btn-primary btn-peminjaman w-100">
                                        Pinjam
                                    </button>
                                @endif
                            </td>
                            <td>
                                {{-- QR ditampilkan sebagai img base64, klik buka modal --}}
                                <a href="#"
                                    class="btn-show-qr"
                                    data-kode="{{ $aset->kode }}"
                                    data-nama="{{ $aset->nama_aset }}"
                                    data-qrbase64="{{ $qrBase64 }}">
                                    <img src="{{ $qrBase64 }}" width="50" height="50" alt="QR {{ $aset->kode }}">
                                </a>
                                <div class="small text-muted">{{ $aset->kode }}</div>
                            </td>
                            <td>{{ $aset->nama_aset }}</td>
                            <td>
                                @if ($aset->gambar)
                                    <img class="img-thumbnail mx-auto d-block"
                                        src="{{ asset('storage/' . $aset->gambar) }}"
                                        alt="Gambar {{ $aset->nama_aset }}" width="60px">
                                @else
                                    <span class="text-muted small">-</span>
                                @endif
                            </td>
                            <td>{{ $aset->nama_kategori }}</td>
                            <td>{{ $aset->nama_lokasi }}</td>
                            @if (session('userdata')['status'] == 'ADMIN')
                                <td>{{ number_format($aset->nilai_aset, 0, ',', '.') }}</td>
                            @endif
                        </tr>
                        @empty
                        <tr>
                            <td colspan="7" class="text-center text-muted py-4">
                                <i class="fas fa-box-open fa-2x mb-2 d-block"></i>
                                Tidak ada data aset ditemukan.
                            </td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            <!-- Bootstrap Pagination -->
            <div class="d-flex justify-content-between align-items-center mt-3">
                <small class="text-muted">
                    Menampilkan {{ $asets->firstItem() }}–{{ $asets->lastItem() }} dari {{ $asets->total() }} data
                </small>
                {{ $asets->links('pagination::bootstrap-4') }}
            </div>

        </div>
    </div>
</div>

{{-- ======================================================
     MODAL PEMINJAMAN
     ====================================================== --}}
<div class="modal fade" id="peminjamanModal" tabindex="-1" role="dialog" data-backdrop="static">
    <div class="modal-dialog modal-md" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <img src="{{ asset('backend/img/logo/logosa.png') }}" alt="" width="40px">
                <h5 class="modal-title">Form Peminjaman</h5>
                <button type="button" class="close" data-dismiss="modal">
                    <span>&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <form action="{{ url('peminjaman/tambah') }}" id="form-peminjaman" method="post">
                    @csrf
                    <input type="hidden" name="id_aset" id="modal_id_aset">
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Nama Aset</label>
                        <div class="col-md-9">
                            <input type="text" readonly id="nama" name="nama" class="form-control">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Jam Peminjaman</label>
                        <div class="col-md-9">
                            <input type="time" required name="jam_peminjaman" class="form-control"
                                value="{{ now()->format('H:i') }}">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Jam Pengembalian</label>
                        <div class="col-md-9">
                            <input type="time" required name="jam_pengembalian" class="form-control">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Tanggal Peminjaman</label>
                        <div class="col-md-9">
                            <input type="date" required name="tanggal_peminjaman" class="form-control"
                                value="{{ now()->format('Y-m-d') }}">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Deadline Pengembalian</label>
                        <div class="col-md-9">
                            <input type="date" required name="deadline_pengembalian" class="form-control">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Tanggal Pengembalian</label>
                        <div class="col-md-9">
                            <input type="date" required name="tanggal_pengembalian" class="form-control">
                        </div>
                    </div>
                    <div class="form-group row">
                        <label class="col-md-3 col-form-label">Keperluan</label>
                        <div class="col-md-9">
                            <textarea required name="keperluan" class="form-control" rows="3"></textarea>
                        </div>
                    </div>
                    <div class="modal-footer px-0">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Tutup</button>
                        <button type="submit" class="btn btn-success">Pinjam</button>
                    </div>
                </form>
            </div>
        </div>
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

{{-- iframe tersembunyi untuk print --}}
<iframe id="printFrame" style="display:none;"></iframe>

<audio id="beep-sound" src="{{ asset('sounds/beep.mp3') }}" preload="auto"></audio>

<script src="https://unpkg.com/html5-qrcode" type="text/javascript"></script>
<script>
window.addEventListener("load", function () {

    var activeKode    = '';
    var activeNama    = '';
    var activeQrBase64 = '';

    // ── Auto-submit saat mengetik ──────────────────────────
    var typingTimer;
    document.getElementById('q').addEventListener('keyup', function () {
        clearTimeout(typingTimer);
        typingTimer = setTimeout(function () {
            document.getElementById('form-search').submit();
        }, 400);
    });
    document.getElementById('q').addEventListener('keydown', function () {
        clearTimeout(typingTimer);
    });

    // ── Modal Peminjaman ───────────────────────────────────
    document.querySelectorAll('.btn-peminjaman').forEach(function (el) {
        el.addEventListener('click', function () {
            document.getElementById('modal_id_aset').value = this.dataset.id;
            document.getElementById('nama').value          = this.dataset.nama;
            $('#peminjamanModal').modal('show');
        });
    });

    // ── Klik QR → buka modal ──────────────────────────────
    document.querySelectorAll('.btn-show-qr').forEach(function (el) {
        el.addEventListener('click', function (e) {
            e.preventDefault();

            activeKode     = this.dataset.kode;
            activeNama     = this.dataset.nama;
            activeQrBase64 = this.dataset.qrbase64;

            document.getElementById('qrModalKode').textContent = activeKode;
            document.getElementById('qrModalBody').innerHTML =
                '<img src="' + activeQrBase64 + '" style="width:180px;height:180px;" alt="QR">' +
                '<p class="mt-2 mb-0 font-weight-bold">' + activeKode + '</p>' +
                '<small class="text-muted">' + activeNama + '</small>';

            $('#qrModal').modal('show');
        });
    });

    // ── Cetak via iframe (tidak bisa diblokir Chrome) ─────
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
                '<img src="' + activeQrBase64 + '" alt="QR ' + activeKode + '">' +
                '<p>' + activeKode + '</p>' +
                '<small>' + activeNama + '</small>' +
                '<script>window.onload = function(){ window.print(); };<\/script>' +
            '</body></html>'
        );
        doc.close();
    });

    // ── Download PNG ──────────────────────────────────────
    document.getElementById('btnDownloadQR').addEventListener('click', function () {
        if (!activeQrBase64) {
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
        img.src = activeQrBase64;
    });

    // ── QR Scanner ────────────────────────────────────────
    function onScanSuccess(decodedText) {
        document.getElementById('q').value = decodedText;
        document.getElementById('beep-sound').play();
        document.getElementById('form-search').submit();
    }

    var html5QrcodeScanner = new Html5QrcodeScanner(
        "reader",
        { fps: 10, qrbox: { width: 250, height: 250 } },
        false
    );
    html5QrcodeScanner.render(onScanSuccess, function () {});

});
</script>
@endsection