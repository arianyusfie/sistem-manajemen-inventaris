<!-- Bootstrap Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css">

<style>
:root {
  --background: #fdfbfbff;
  --hover-light: #dfd8d8ff;
  --text-dark: #444;
  --text-muted:  #444;
  --border-light: #dfdbdbff;
}

/* ===== SIDEBAR ===== */
.sidebar {
  background: var(--background) !important;
  color: var(--text-dark);
  border-right: 1px solid var(--border-light);
  border-radius: 12px;
  overflow: hidden;
  transition: all 0.3s ease;
  font-family: "Poppins", sans-serif;
}

/* Brand Section */
.sidebar-brand {
  background: var(--background) !important;
  padding: 1rem;
  border-bottom: 1px solid var(--border-light);
}

.sidebar-brand-text {
  color: var(--text-dark) !important;
  font-weight: 600;
}

/* Divider line */
.sidebar hr.sidebar-divider {
  border-color: var(--border-light);
  opacity: 0.5;
}

/* Sidebar nav items */
.sidebar .nav-item {
  position: relative;
  margin: 4px 4px;
  border-radius: 10px;
  transition: all 0.2s ease-in-out;
}

.sidebar .nav-item a.nav-link {
  display: flex;
  align-items: center;
  color: var(--text-dark);
  padding: 12px 12px;
  border-radius: 10px;
  transition: all 0.25s ease;
  font-weight: 500;
}

.sidebar .nav-item a.nav-link i {
  min-width: 30px;
  font-size: 1.1rem;
  text-align: center;
  transition: color 0.3s ease;
}

.sidebar .nav-item a.nav-link span {
  transition: color 0.3s ease;
}

/* Hover effect */
.sidebar .nav-item:hover {
  background-color: var(--hover-light);
}

.sidebar .nav-item:hover a.nav-link {
  color: var(--text-dark);
  font-weight: 600;
}

/* Active item */
.sidebar .nav-item.active {
  background-color: var(--hover-light);
  border-left: 4px solid #999;
}

.sidebar .nav-item.active a.nav-link {
  color: var(--text-dark);
  font-weight: 600;
}

/* Collapsible section */
.sidebar .collapse-inner {
  background-color: #fafafa;
  border-radius: 10px;
  margin: 0 12px;
  padding: 0.5rem 0;
  border: 1px solid var(--border-light);
}

.sidebar .collapse-inner a {
  color: var(--text-dark);
  font-weight: 400;
  padding: 8px 20px;
  display: block;
  border-radius: 8px;
  transition: background 0.2s ease;
}

.sidebar .collapse-inner a:hover {
  background-color: var(--hover-light);
  color: var(--text-dark);
  font-weight: 500;
}

/* Logout button */
.sidebar .nav-item:last-child a.nav-link {
  color:  #444;
  font-weight: 600;
}

.sidebar .nav-item:last-child:hover {
  background-color: #ffecec;
}

.sidebar .nav-item:last-child:hover a.nav-link {
  color: #444;
}

/* Scrollbar (halus & abu-abu muda) */
.sidebar::-webkit-scrollbar {
  width: 8px;
}

.sidebar::-webkit-scrollbar-thumb {
  background-color: #d0d0d0;
  border-radius: 8px;
}

.sidebar::-webkit-scrollbar-track {
  background-color: #f8f8f8;
}
/* ===== Efek Hover Halus Sidebar ===== */
.sidebar .nav-item {
  position: relative;
  margin: 4px 4px;
  border-radius: 10px;
  overflow: hidden;
  transition: all 0.3s ease; /* transisi halus */
}

/* Tambah animasi latar & pergeseran sedikit saat hover */
.sidebar .nav-item:hover {
  background-color: var(--hover-light);
  transform: translateX(4px); /* geser halus ke kanan */
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06); /* bayangan lembut */
}

/* Link di dalam nav-item */
.sidebar .nav-item a.nav-link {
  display: flex;
  align-items: center;
  color: var(--text-dark);
  padding: 12px 12px;
  border-radius: 10px;
  font-weight: 500;
  transition: color 0.3s ease, transform 0.3s ease;
}

/* Saat hover: teks & ikon sedikit berubah */
.sidebar .nav-item:hover a.nav-link {
  color: #222;
  transform: translateX(3px); /* efek geser lembut */
}

/* Efek untuk ikon */
.sidebar .nav-item a.nav-link i {
  min-width: 30px;
  font-size: 1.1rem;
  text-align: center;
  transition: color 0.3s ease, transform 0.3s ease;
}

/* Ikon ikut bergerak dan sedikit membesar saat hover */
.sidebar .nav-item:hover a.nav-link i {
  transform: scale(1.1);
  color: #000;
}

/* Aktif state dengan transisi halus */
.sidebar .nav-item.active {
  background-color: var(--hover-light);
  border-left: 4px solid #888;
  transform: none;
  box-shadow: inset 0 0 5px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
}

.sidebar .nav-item.active a.nav-link {
  color: #222;
  font-weight: 600;
}

/* Logout hover warna lebih lembut */
.sidebar .nav-item:last-child:hover {
  background-color: #ffecec;
  transform: translateX(3px);
  box-shadow: 0 4px 10px rgba(255, 100, 100, 0.15);
}

</style>

<!-- ===== HTML SIDEBAR ===== -->
<ul class="navbar-nav sidebar sidebar-light accordion" id="accordionSidebar">

  <!-- Sidebar Brand -->
  <div class="sidebar-brand d-flex align-items-center justify-content-center bg-light">
      <div class="sidebar-brand-icon">
          <img src="{{ asset('backend/') }}/img/logo/logosa.png" width="50">
      </div>
      <div class="sidebar-brand-text mx-3 font-weight-bold">Manajemen Inventaris</div>
  </div>
  <hr class="sidebar-divider my-0">

  <!-- Dashboard -->
  <li class="nav-item {{ (request()->is('/')) ? 'active' : '' }}">
      <a class="nav-link" href="{{ url('/') }}">
          <i class="bi bi-house-door-fill"></i>
          <span class="font-weight-bold">Dashboard</span>
      </a>
  </li>

  @if (session('userdata')['status'] == 'ADMIN')
  <!-- Admin Menu -->
  <li class="nav-item {{ (request()->is('pindai')) ? 'active' : '' }}">
      <a href="{{ url('/pindai') }}" class="nav-link">
          <i class="bi bi-search"></i>
          <span class="font-weight-bold">Pindai</span>
      </a>
  </li>
  <li class="nav-item {{ (request()->is('pegawai')) ? 'active' : '' }}">
      <a href="{{ url('/pegawai') }}" class="nav-link">
          <i class="bi bi-people-fill"></i>
          <span class="font-weight-bold">Pengguna</span>
      </a>
  </li>
  <li class="nav-item {{ (request()->is('kategori')) ? 'active' : '' }}">
      <a href="{{ url('/kategori') }}" class="nav-link">
          <i class="bi bi-tags-fill"></i>
          <span class="font-weight-bold">Kategori</span>
      </a>
  </li>
  <li class="nav-item {{ (request()->is('lokasi')) ? 'active' : '' }}">
      <a href="{{ url('/lokasi') }}" class="nav-link">
          <i class="bi bi-geo-alt-fill"></i>
          <span class="font-weight-bold">Lokasi</span>
      </a>
  </li>
  <li class="nav-item {{ (request()->is('aset')) ? 'active' : '' }}">
      <a href="{{ url('/aset') }}" class="nav-link">
          <i class="bi bi-briefcase-fill"></i>
          <span class="font-weight-bold">Aset</span>
      </a>
  </li>
  <li class="nav-item {{ (request()->is('riwayat')) ? 'active' : '' }}">
      <a href="{{ url('/riwayat') }}" class="nav-link">
          <i class="bi bi-clock-history"></i>
          <span class="font-weight-bold">Riwayat Aset</span>
      </a>
  </li>
  <!-- Collapsible Section -->
  <li class="nav-item">
      <a class="nav-link collapsed" href="#" data-toggle="collapse" data-target="#collapseForm"
          aria-expanded="true" aria-controls="collapseForm">
          <i class="bi bi-box-arrow-in-down"></i>
          <span class="font-weight-bold">Pinjam</span>
      </a>
      <div id="collapseForm" class="collapse" aria-labelledby="headingForm" data-parent="#accordionSidebar">
          <div class="bg-white py-2 collapse-inner rounded">
              <h6 class="collapse-header text-muted">Pinjam</h6>
              <a class="collapse-item text-dark" href="{{ url('/peminjaman') }}">Peminjaman</a>
              <a class="collapse-item text-dark" href="{{ url('/peminjaman/data') }}">Data Peminjaman</a>
          </div>
      </div>
  </li>

  @else
  <!-- User Menu -->
  <li class="nav-item {{ (request()->is('peminjaman')) ? 'active' : '' }}">
      <a href="{{ url('/peminjaman') }}" class="nav-link">
          <i class="bi bi-box-arrow-in-down"></i>
          <span class="font-weight-bold">Pinjam</span>
      </a>
  </li>
  @endif
  <!-- Logout -->
  <li class="nav-item">
      <a class="nav-link" href="{{ url('logout') }}">
          <i class="bi bi-box-arrow-right"></i>
          <span class="font-weight-bold">Logout</span>
      </a>
  </li>
</ul>
