<nav class="navbar navbar-expand-lg navbar-light shadow-sm topbar mb-4 static-top">
    <button id="sidebarToggleTop" class="btn btn-light rounded mr-3">
        <i class="fa fa-bars"></i>
    </button>
    <ul class="navbar-nav ml-auto align-items-center">
        <li class="nav-item dropdown no-arrow">
            <h5 class="nav-link dropdown-toggle text-dark font-weight-bold" href="#" id="userDropdown" role="button" 
                data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                <i class="fas fa-user-circle mr-2"></i>
                Hallo, {{ session('userdata')['nama_pegawai'] }}!
            </h5>
        </li>
    </ul>
</nav>
