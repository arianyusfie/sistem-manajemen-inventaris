@extends('includes.template')
@section('content')
<style>
    .dashboard-card {
        border-radius: 15px;
        transition: all 0.3s ease;
    }
    .dashboard-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.15);
    }
    .dashboard-card .card-body {
        padding: 20px;
    }
    .dashboard-card .title {
        font-size: 0.9rem;
        font-weight: bold;
        letter-spacing: 0.5px;
    }
    .dashboard-card .value {
        font-size: 1.8rem;
        font-weight: bold;
    }
</style>

<div class="container-fluid">

    {{-- ── Baris 1: Statistik Card ────────────────── --}}
    <div class="row mb-4">

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/pegawai') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-primary mb-1">User</div>
                            <div class="value text-dark">{{ $total_pegawai }}</div>
                        </div>
                        <i class="fas fa-users fa-2x text-primary"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/aset') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-success mb-1">Total Aset</div>
                            <div class="value text-dark">{{ $total_aset }}</div>
                        </div>
                        <i class="fas fa-folder-open fa-2x text-success"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/peminjaman') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-warning mb-1">Aset Sedang Digunakan</div>
                            <div class="value text-dark">{{ $total_peminjaman ?? '-' }}</div>
                        </div>
                        <i class="fas fa-handshake fa-2x text-warning"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/aset?kondisi=Baik') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-success mb-1">Aset Baik</div>
                            <div class="value text-dark">{{ $aset_baik }}</div>
                        </div>
                        <i class="fas fa-check-circle fa-2x text-success"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/aset?kondisi=Kurang Baik') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-warning mb-1">Aset Kurang Baik</div>
                            <div class="value text-dark">{{ $aset_kurang_baik }}</div>
                        </div>
                        <i class="fas fa-exclamation-circle fa-2x text-warning"></i>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-xl-4 col-md-6 col-12 mb-2">
            <a href="{{ url('/aset?kondisi=Rusak') }}" class="text-decoration-none">
                <div class="card dashboard-card shadow border-0">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <div class="title text-uppercase text-danger mb-1">Aset Rusak</div>
                            <div class="value text-dark">{{ $aset_rusak }}</div>
                        </div>
                        <i class="fas fa-times-circle fa-2x text-danger"></i>
                    </div>
                </div>
            </a>
        </div>

    </div>

    {{-- ── Baris 2: Chart ──────────────────────────── --}}
    <div class="row">

        {{-- Chart Bar Peminjaman --}}
        <div class="col-xl-8 col-md-12 col-12 mb-3">
            <div class="card shadow-lg border-0 h-100">
                <div class="card-header bg-success text-white">
                    <i class="fas fa-chart-bar mr-2"></i>
                    Peminjaman Aset Per Bulan ({{ now()->year }})
                </div>
                <div class="card-body">
                    <canvas id="peminjamanChart" height="80"></canvas>
                </div>
            </div>
        </div>

        {{-- Chart Pie Kondisi --}}
        <div class="col-xl-4 col-md-12 col-12 mb-3">
            <div class="card shadow-lg border-0 h-100">
                <div class="card-header bg-primary text-white">
                    <i class="fas fa-chart-pie mr-2"></i>
                    Kondisi Aset (Persentase)
                </div>
                <div class="card-body d-flex flex-wrap justify-content-center align-items-center">

                    {{-- Canvas dibungkus div dengan ukuran relatif --}}
                    <div style="position:relative; width:160px; height:160px; flex-shrink:0;">
                        <canvas id="kondisiAsetChart"></canvas>
                    </div>

                    {{-- Legend manual --}}
                    <div class="ml-3 mt-2">
                        <div class="d-flex align-items-center mb-2">
                            <div style="width:14px;height:14px;background:#28a745;border-radius:3px;margin-right:8px;flex-shrink:0;"></div>
                            <span style="font-size:.85rem;">Baik ({{ $aset_baik }})</span>
                        </div>
                        <div class="d-flex align-items-center mb-2">
                            <div style="width:14px;height:14px;background:#ffc107;border-radius:3px;margin-right:8px;flex-shrink:0;"></div>
                            <span style="font-size:.85rem;">Kurang Baik ({{ $aset_kurang_baik }})</span>
                        </div>
                        <div class="d-flex align-items-center">
                            <div style="width:14px;height:14px;background:#dc3545;border-radius:3px;margin-right:8px;flex-shrink:0;"></div>
                            <span style="font-size:.85rem;">Rusak ({{ $aset_rusak }})</span>
                        </div>
                    </div>

                </div>
            </div>
        </div>

    </div>

</div>

{{-- Script Chart.js --}}
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    // ── Chart Bar Peminjaman ──────────────────────────────
    const ctx = document.getElementById('peminjamanChart').getContext('2d');
    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: {!! $chart_labels !!},
            datasets: [{
                label: 'Jumlah Peminjaman',
                data: {!! $chart_data !!},
                backgroundColor: 'rgba(40, 156, 63, 0.6)',
                borderColor: 'rgba(40, 156, 63, 1)',
                borderWidth: 1,
                borderRadius: 6
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: { stepSize: 1 }
                }
            },
            plugins: {
                legend: { display: false }
            }
        }
    });

    // ── Chart Doughnut Kondisi Aset ───────────────────────
    const ctxKondisi = document.getElementById('kondisiAsetChart').getContext('2d');
    new Chart(ctxKondisi, {
        type: 'doughnut',
        data: {
            labels: ['Baik', 'Kurang Baik', 'Rusak'],
            datasets: [{
                data: [{{ $aset_baik }}, {{ $aset_kurang_baik }}, {{ $aset_rusak }}],
                backgroundColor: ['#28a745', '#ffc107', '#dc3545'],
                borderWidth: 0
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: true,
            plugins: {
                legend: { display: false }
            }
        }
    });
</script>

@endsection