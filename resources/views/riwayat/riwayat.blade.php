@extends('includes.template')

@section('content')
<div class="main-content">
    <div class="section__content section__content--p30">
        <div class="container-fluid">

            <div class="row mb-3">
                <div class="col-md-6">
                    <h2 class="title-1 text-success">Riwayat Perubahan Aset</h2>
                </div>
                <div class="col-md-6 text-right">
                    <a href="{{ route('riwayat.cetak', request()->query()) }}"
                        target="_blank" class="btn btn-danger shadow-sm">
                        <i class="fas fa-file-pdf"></i> Cetak PDF
                    </a>
                </div>
                <hr>
            </div>

            @if (session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
            @endif

            {{-- Filter --}}
            <form action="" method="get" class="mb-3">
                <div class="row">
                    <div class="col-md-3 mb-2">
                        <input type="text" name="q" value="{{ request('q') }}"
                            placeholder="Cari kode / nama aset..."
                            class="form-control border-success shadow-sm">
                    </div>
                    <div class="col-md-3 mb-2">
                        <select name="field" class="form-control border-success shadow-sm">
                            <option value="">Semua Perubahan</option>
                            <option value="Kondisi"    {{ request('field') == 'Kondisi'    ? 'selected' : '' }}>Kondisi</option>
                            <option value="Lokasi"     {{ request('field') == 'Lokasi'     ? 'selected' : '' }}>Lokasi</option>
                            <option value="Keterangan" {{ request('field') == 'Keterangan' ? 'selected' : '' }}>Keterangan</option>
                        </select>
                    </div>
                    <div class="col-md-2 mb-2">
                        <input type="date" name="dari" value="{{ request('dari') }}"
                            class="form-control border-success shadow-sm">
                    </div>
                    <div class="col-md-2 mb-2">
                        <input type="date" name="sampai" value="{{ request('sampai') }}"
                            class="form-control border-success shadow-sm">
                    </div>
                    <div class="col-md-2 mb-2">
                        <button type="submit" class="btn btn-success shadow-sm w-100">
                            <i class="fas fa-search"></i> Filter
                        </button>
                    </div>
                </div>
            </form>

            {{-- Info jumlah --}}
            <div class="mb-2 text-muted small">
                Menampilkan {{ $riwayats->firstItem() }}–{{ $riwayats->lastItem() }}
                dari {{ $riwayats->total() }} riwayat
            </div>

            {{-- Tabel --}}
            <div class="table-responsive shadow-sm rounded">
                <table class="table table-striped table-hover border text-center">
                    <thead class="bg-success text-white">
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
                            <td>{{ $riwayats->firstItem() + $i }}</td>
                            <td>{{ \Carbon\Carbon::parse($r->created_at)->format('d/m/Y H:i') }}</td>
                            <td>{{ $r->kode_aset }}</td>
                            <td>{{ $r->nama_aset }}</td>
                            <td>
                                @php
                                    $badgeClass = match($r->field_diubah) {
                                        'Kondisi'     => 'badge-warning',
                                        'Lokasi'      => 'badge-info',
                                        'Keterangan'  => 'badge-secondary',
                                        default       => 'badge-light',
                                    };
                                @endphp
                                <span class="badge {{ $badgeClass }} p-1">
                                    {{ $r->field_diubah }}
                                </span>
                            </td>
                            <td class="text-danger">{{ $r->nilai_lama ?? '-' }}</td>
                            <td class="text-success font-weight-bold">{{ $r->nilai_baru ?? '-' }}</td>
                            <td>{{ $r->diubah_oleh ?? '-' }}</td>
                        </tr>
                        @empty
                        <tr>
                            <td colspan="8" class="text-center text-muted py-4">
                                <i class="fas fa-history fa-2x mb-2 d-block"></i>
                                Belum ada riwayat perubahan aset.
                            </td>
                        </tr>
                        @endforelse
                    </tbody>
                </table>
            </div>

            {{-- Pagination --}}
            <div class="d-flex justify-content-end mt-3">
                {{ $riwayats->links('pagination::bootstrap-4') }}
            </div>

        </div>
    </div>
</div>
@endsection