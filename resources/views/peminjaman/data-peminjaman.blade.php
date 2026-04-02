@extends('includes.template')
@section('content')
<!-- MAIN CONTENT-->
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            <h2 class="mb-4">Data Peminjaman</h2>
            
            <div class="card shadow-sm p-4 mb-4">
                <div class="d-flex justify-content-between align-items-start flex-wrap">
                    <!-- QR Code Scanner -->
                    <div id="reader" style="width: 350px; min-width: 300px;" class="mb-3 mb-md-0"></div>

                    <!-- Form Pencarian -->
                    <div class="w-40">
                        <form action="" method="get" class="input-group mb-3">
                            <input type="text" class="form-control" placeholder="Status" id="status" name="status" value="{{ request('status') }}">
                            <div class="input-group-append">
                                <button class="btn btn-success" type="submit">Cari</button>
                            </div>
                        </form>
                        <a class="btn btn-success w-100" target="_blank" href="{{ url('peminjaman/data/cetak') }}">
                            <i class="zmdi zmdi-print"></i> Cetak PDF
                        </a>
                    </div>
                </div>
            </div>

            <!-- Alert messages -->
            <div id="alert-container">
                @if (session('error'))
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        {{ session('error') }}
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                @endif
                @if (session('success'))
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        {{ session('success') }}
                        <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                @endif
            </div>
            
            <div class="table-responsive">
                <table class="table table-bordered table-striped text-center">
                    <thead class="bg-success text-white text-center">
                        <tr>
                            <th>Konfirmasi</th>
                            <th>No.</th>
                            <th>Status</th>
                            <th>QR Code</th>
                            <th>Nama</th>
                            <th>Kategori</th>
                            <th>Gambar</th>
                            <th>Nama Peminjam</th>
                            <th>Jam Peminjaman</th>
                            <th>Jam Pengembalian</th>
                            <th>Tanggal Peminjaman</th>
                            <th>Deadline Pengembalian</th>
                            <th>Tanggal Pengembalian</th>
                            <th>Keperluan</th>
                        </tr>
                    </thead>
                    <tbody>
                        @php $no = 1; @endphp
                        @foreach ($asets as $peminjaman)
                        <tr>
                            <td>
                                @if ($peminjaman['status_peminjaman'] == 'PROSES')
                                    <button data-id="{{ $peminjaman['id_peminjaman'] }}" data-status="diterima" data-href="{{ url('peminjaman/update?id=' . $peminjaman['id_peminjaman'] . '&status=diterima') }}" class="btn btn-success btn-sm btn-terima">Diterima</button>
                                    <button data-id="{{ $peminjaman['id_peminjaman'] }}" data-status="ditolak" data-href="{{ url('peminjaman/update?id=' . $peminjaman['id_peminjaman'] . '&status=ditolak') }}" class="btn btn-danger btn-sm btn-tolak">Ditolak</button>
                                @elseif ($peminjaman['status_peminjaman'] == 'DITERIMA')
                                    <button data-id="{{ $peminjaman['id_peminjaman'] }}" data-status="selesai" data-href="{{ url('peminjaman/update?id=' . $peminjaman['id_peminjaman'] . '&status=selesai') }}" class="btn btn-primary btn-sm btn-selesai">Selesai</button>
                                @endif
                            </td>
                            <td>{{ $no++ }}</td>
                            <td><span class="badge badge-info">{{ $peminjaman['status_peminjaman'] }}</span></td>
                            <td>{!! QrCode::size(80)->generate($peminjaman['qr_code']) !!}</td>
                            <td>{{ $peminjaman['nama_aset'] }}</td>
                            <td>{{ $peminjaman['nama_kategori'] }}</td>
                            <td>
                                @if ($peminjaman['gambar'])
                                    <img class="img-thumbnail" src="{{ asset('storage/' . $peminjaman['gambar']) }}" alt="" width="50px">
                                @endif
                            </td>
                            <td>{{ $peminjaman['nama_pegawai'] }}</td>
                            <td>{{ $peminjaman['jam_peminjaman'] }}</td>
                            <td>{{ $peminjaman['jam_pengembalian'] }}</td>
                            <td>{{ $peminjaman['tanggal_peminjaman'] }}</td>
                            <td>{{ $peminjaman['deadline_pengembalian'] }}</td>
                            <td>{{ $peminjaman['tanggal_pengembalian'] }}</td>
                            <td>{{ $peminjaman['keperluan'] }}</td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection

<!-- Tambahkan library QR & sound -->
<script src="https://unpkg.com/html5-qrcode"></script>
<audio id="beep-sound" src="{{ asset('sound/beep.mp3') }}" preload="auto"></audio>

<!-- Bootstrap JS (untuk alert & modal) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.bundle.min.js"></script>

<script>
document.addEventListener("DOMContentLoaded", function () {
    // === Fungsi ketika QR berhasil discan ===
    function onScanSuccess(decodedText) {
        document.getElementById('beep-sound').play();

        fetch(`/peminjaman/search?q=${decodedText}`)
            .then(response => response.json())
            .then(data => {
                const tbody = document.querySelector("table.table-bordered tbody");
                tbody.innerHTML = "";

                if (!data || data.length === 0) {
                    tbody.innerHTML = `
                        <tr>
                            <td colspan="13" class="text-center text-muted py-3">
                                Data peminjaman tidak ditemukan untuk QR: <b>${decodedText}</b>
                            </td>
                        </tr>`;
                    return;
                }

                data.forEach((item, index) => {
    tbody.innerHTML += `
        <tr class="text-center">
            <td>
                ${item.status_peminjaman === 'PROSES' ? `
                    <button class="btn btn-success btn-sm btn-update" data-id="${item.id_peminjaman}" data-status="diterima">Diterima</button>
                    <button class="btn btn-danger btn-sm btn-update" data-id="${item.id_peminjaman}" data-status="ditolak">Ditolak</button>
                ` : item.status_peminjaman === 'DITERIMA' ? `
                    <button class="btn btn-primary btn-sm btn-update" data-id="${item.id_peminjaman}" data-status="selesai">Selesai</button>
                ` : '-'}
                        </td>
                        <td>${index + 1}</td>
                        <td><span class="badge bg-info">${item.status_peminjaman}</span></td>
                        <td><img src="https://api.qrserver.com/v1/create-qr-code/?size=80x80&data=${item.qr_code}" alt="QR Code"></td>
                        <td>${item.nama_aset ?? '-'}</td>
                        <td>${item.nama_kategori ?? '-'}</td>
                        <td>${item.gambar ? `<img src="/storage/${item.gambar}" class="img-thumbnail" width="50px">` : '-'}</td>
                        <td>${item.nama_pegawai ?? '-'}</td>
                        <td>${item.jam_peminjaman ?? '-'}</td>
                        <td>${item.jam_pengembalian ?? '-'}</td>
                        <td>${item.tanggal_peminjaman ?? '-'}</td>
                        <td>${item.deadline_pengembalian ?? '-'}</td>
                        <td>${item.tanggal_pengembalian ?? '-'}</td>
                        <td>${item.keperluan ?? '-'}</td>
                    </tr>
                `;
            });

            })
            .catch(err => console.error("Gagal ambil data:", err));
    }

    function onScanFailure(error) { /* abaikan */ }

    // aktifkan scanner
    let html5QrcodeScanner = new Html5QrcodeScanner("reader", { fps: 10, qrbox: { width: 250, height: 250 } }, false);
    html5QrcodeScanner.render(onScanSuccess, onScanFailure);
});

// === Event klik tombol konfirmasi ===
document.addEventListener("click", function(e) {
    if (e.target.classList.contains("btn-update")) {
        e.preventDefault();
        const button = e.target;
        const id = button.getAttribute("data-id");
        const status = button.getAttribute("data-status");

        if (!confirm(`Yakin ingin ubah status menjadi "${status}"?`)) return;

        fetch(`/peminjaman/update?id=${id}&status=${status}`, { method: "GET" })
            .then(response => response.text())
            .then(() => {
                // tampilkan alert bootstrap (bukan alert bawaan browser)
                const alertBox = document.createElement('div');
                alertBox.className = 'alert alert-success alert-dismissible fade show mt-3';
                alertBox.role = 'alert';
                alertBox.innerHTML = `
                    Status peminjaman berhasil diperbarui menjadi <strong>${status}</strong>!
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                `;
                document.getElementById('alert-container').appendChild(alertBox);

                setTimeout(() => location.reload(), 2000); // reload setelah 2 detik
            })
            .catch(err => {
                console.error("Gagal update status:", err);
                const alertBox = document.createElement('div');
                alertBox.className = 'alert alert-danger alert-dismissible fade show mt-3';
                alertBox.role = 'alert';
                alertBox.innerHTML = `
                    Terjadi kesalahan saat memperbarui status.
                    <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                `;
                document.getElementById('alert-container').appendChild(alertBox);
            });
    }
});
</script>
