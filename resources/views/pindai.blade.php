@extends('includes.template')
@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">
            <h2 class="title-1 text-success">Pindai Aset</h2>
            <hr>

            {{-- Scanner Section --}}
            <div class="row">
                <div class="col-lg-6">
                    <div id="reader" style="width:100%; max-width:350px; margin:auto;"></div>
                </div>
                <div class="col-lg-4">
                    <form id="form-search" method="get" action="{{ url('pindai') }}" class="form-horizontal">
                        <div class="form-group">
                            <label for="q">Kode / QR Aset</label>
                            <input type="text" id="q" name="q" class="form-control" placeholder="Scan atau masukkan kode aset...">
                        </div>
                        <button type="submit" class="btn btn-success shadow-sm">
                            <i class="fa fa-search"></i> Cari
                        </button>
                    </form>
                </div>
            </div>

            <hr>

            {{-- Detail Aset Section --}}
            <div class="row mt-4">
                <div class="col-lg-12">
                    @if (isset($aset))
                        <div class="card shadow-sm">
                            <div class="card-header bg-success text-white d-flex justify-content-between align-items-center">
                                <h3 class="mb-0"><strong>Detail Aset</strong></h3>
                                <a href="{{ url('aset/edit/' . $aset->id_aset) }}" class="btn btn-light btn-sm shadow-sm">
                                    <i class="fas fa-edit"></i> Edit Aset
                                </a>
                            </div>
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-md-6">
                                        <table class="table table-bordered">
                                            <tr>
                                                <th>Kode Aset</th>
                                                <td>{{ $aset->kode }}</td>
                                            </tr>
                                            <tr>
                                                <th>Nama Aset</th>
                                                <td>{{ $aset->nama_aset }}</td>
                                            </tr>
                                            <tr>
                                                <th>Kategori</th>
                                                <td>{{ $aset->kategori->nama ?? '-' }}</td>
                                            </tr>
                                            <tr>
                                                <th>Tanggal Pembelian</th>
                                                <td>{{ $aset->tanggal_pembelian }}</td>
                                            </tr>
                                            <tr>
                                                <th>Nilai Aset</th>
                                                <td>{{ number_format($aset->nilai_aset, 0, ',', '.') }}</td>
                                            </tr>
                                        </table>
                                    </div>
                                    <div class="col-md-6">
                                        <table class="table table-bordered">
                                            <tr>
                                                <th>Lokasi</th>
                                                <td>{{ $aset->lokasi->nama ?? '-' }}</td>
                                            </tr>

                                            {{-- Bagian kondisi bisa diedit --}}
                                            <tr>
                                                <th>Kondisi</th>
                                                <td>
                                                    <form action="{{ route('pindai.update', $aset->id_aset) }}" method="POST" class="form-inline">
                                                        @csrf
                                                        <select name="kondisi" class="form-control form-control-sm mr-2">
                                                            <option value="Baik" {{ $aset->kondisi == 'Baik' ? 'selected' : '' }}>Baik</option>
                                                            <option value="Kurang Baik" {{ $aset->kondisi == 'Kurang Baik' ? 'selected' : '' }}>Kurang Baik</option>
                                                            <option value="Rusak" {{ $aset->kondisi == 'Rusak' ? 'selected' : '' }}>Rusak</option>
                                                        </select>
                                                        <button type="submit" class="btn btn-sm btn-success">
                                                            <i class="fa fa-save"></i> Simpan
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                            <tr>
                                                <th>Detail Aset</th>
                                                <td>{{ $aset->detail_aset }}</td>
                                            </tr>
                                            <tr>
                                                <th>Gambar</th>
                                                <td>
                                                    @if($aset->gambar)
                                                        <img src="{{ asset('storage/'.$aset->gambar) }}" width="150" class="img-thumbnail">
                                                    @else
                                                        <span class="text-muted">Tidak ada gambar</span>
                                                    @endif
                                                </td>
                                            </tr>
                                        </table>
                                    </div>
                                </div>
                            </div>
                        </div>
                    @elseif(request('q'))
                        <div class="alert alert-danger text-center">
                            Data aset dengan kode <strong>{{ request('q') }}</strong> tidak ditemukan.
                        </div>
                    @else
                        <div class="alert alert-success text-center">
                            Silakan pindai QR Code atau masukkan kode aset untuk melihat detailnya.
                        </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</div>

{{-- Suara Beep --}}
<audio id="beep-sound" src="{{ asset('sounds/beep.mp3') }}" preload="auto"></audio>

{{-- Script QR Scanner --}}
<script src="https://unpkg.com/html5-qrcode" type="text/javascript"></script>
<script>
document.addEventListener("DOMContentLoaded", function () {
    function onScanSuccess(decodedText) {
        document.getElementById('q').value = decodedText;
        document.getElementById('beep-sound').play();
        document.getElementById('form-search').submit();
    }

    let html5QrcodeScanner = new Html5QrcodeScanner(
        "reader",
        { fps: 10, qrbox: { width: 250, height: 250 } },
        false
    );
    html5QrcodeScanner.render(onScanSuccess);
});
</script>
@endsection
