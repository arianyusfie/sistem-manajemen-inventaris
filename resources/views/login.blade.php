<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — Sistem Inventaris SMKSA</title>
    <link href="{{ asset('backend/img/logo/logosa.png') }}" rel="icon">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700;800;900&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        :root {
            --green:      #1a7a3c;
            --green-mid:  #22a050;
            --green-lite: #e8f8ee;
            --yellow:     #f7c948;
            --sky:        #d4eeff;
            --white:      #ffffff;
            --ink:        #1a2e22;
            --muted:      #7a9282;
            --input-bg:   #f4faf6;
            --shadow:     rgba(26,122,60,.18);
        }

        html, body {
            height: 100%;
            font-family: 'Nunito', sans-serif;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            background: linear-gradient(160deg, #e8f8ee 0%, #b8eecb 50%, #7dd4a0 100%);
            padding: 16px;
            overflow-x: hidden;
        }

        /* ── CARD ────────────────────────────────── */
        .card-login {
            background: var(--white);
            border-radius: 32px;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 24px 64px var(--shadow), 0 4px 16px rgba(0,0,0,.06);
            overflow: hidden;
            animation: popIn .6s cubic-bezier(.34,1.56,.64,1) both;
        }

        @keyframes popIn {
            from { opacity: 0; transform: scale(.9) translateY(20px); }
            to   { opacity: 1; transform: scale(1) translateY(0); }
        }

        /* ── TOP SECTION (hijau + ilustrasi) ─────── */
        .card-top {
            background: linear-gradient(145deg, var(--green) 0%, var(--green-mid) 100%);
            padding: 40px 32px 56px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        /* Lingkaran dekoratif */
        .card-top::before {
            content: '';
            position: absolute;
            top: -40px; right: -40px;
            width: 160px; height: 160px;
            background: rgba(255,255,255,.07);
            border-radius: 50%;
        }

        .card-top::after {
            content: '';
            position: absolute;
            bottom: -20px; left: -30px;
            width: 120px; height: 120px;
            background: rgba(255,255,255,.05);
            border-radius: 50%;
        }

        /* Awan kiri */
        .cloud-left, .cloud-right {
            position: absolute;
            top: 24px;
            opacity: .9;
        }
        .cloud-left  { left: 16px; }
        .cloud-right { right: 16px; }

        .cloud-svg { width: 56px; height: auto; }

        /* Ilustrasi karakter */
        .character-wrap {
            position: relative;
            z-index: 2;
            margin: 0 auto 16px;
            width: 110px; height: 110px;
            background: rgba(255,255,255,.15);
            border-radius: 50%;
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 8px 24px rgba(0,0,0,.15);
            animation: float 3s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0); }
            50%       { transform: translateY(-8px); }
        }

        .character-wrap img {
            width: 80px; height: 80px;
            object-fit: contain;
        }

        /* Fallback emoji karakter */
        .character-fallback {
            font-size: 3rem;
            line-height: 1;
        }

        .card-top h2 {
            font-size: 1.55rem;
            font-weight: 900;
            color: var(--white);
            margin-bottom: 6px;
            letter-spacing: -.3px;
            position: relative; z-index: 2;
        }

        .card-top p {
            font-size: .85rem;
            color: rgba(255,255,255,.75);
            position: relative; z-index: 2;
        }

        /* Kurva bawah */
        .card-top-curve {
            position: absolute;
            bottom: -1px; left: 0; right: 0;
        }

        /* ── BOTTOM SECTION (form) ───────────────── */
        .card-bottom {
            padding: 32px 32px 36px;
        }

        /* Alert */
        .alert {
            border-radius: 12px;
            font-size: .84rem;
            padding: 10px 14px;
            margin-bottom: 16px;
            border: none;
        }
        .alert-danger  { background: #fdecea; color: #c0392b; }
        .alert-success { background: #e8f8ee; color: #1a7a3c; }

        /* Input Group */
        .input-group-custom {
            position: relative;
            margin-bottom: 16px;
        }

        .input-group-custom label {
            display: block;
            font-size: .78rem;
            font-weight: 700;
            color: var(--muted);
            text-transform: uppercase;
            letter-spacing: .8px;
            margin-bottom: 6px;
        }

        .input-wrap {
            position: relative;
        }

        .input-wrap .icon {
            position: absolute;
            left: 14px; top: 50%;
            transform: translateY(-50%);
            color: var(--muted);
            font-size: .95rem;
            pointer-events: none;
        }

        .input-wrap input {
            width: 100%;
            height: 50px;
            background: var(--input-bg);
            border: 1.5px solid #e0eee5;
            border-radius: 14px;
            padding: 0 14px 0 42px;
            font-family: 'Nunito', sans-serif;
            font-size: .95rem;
            color: var(--ink);
            transition: border-color .2s, box-shadow .2s;
            outline: none;
        }

        .input-wrap input:focus {
            border-color: var(--green-mid);
            box-shadow: 0 0 0 3px rgba(34,160,80,.12);
            background: var(--white);
        }

        .input-wrap input::placeholder { color: #b0c8ba; }

        /* Toggle password */
        .toggle-pw {
            position: absolute;
            right: 14px; top: 50%;
            transform: translateY(-50%);
            background: none; border: none;
            color: var(--muted);
            cursor: pointer;
            padding: 4px;
            font-size: .9rem;
        }
        .toggle-pw:hover { color: var(--green); }

        /* Submit Button */
        .btn-login {
            width: 100%;
            height: 52px;
            background: linear-gradient(135deg, var(--green) 0%, var(--green-mid) 100%);
            color: var(--white);
            border: none;
            border-radius: 14px;
            font-family: 'Nunito', sans-serif;
            font-size: 1rem;
            font-weight: 800;
            cursor: pointer;
            margin-top: 8px;
            letter-spacing: .3px;
            box-shadow: 0 6px 20px rgba(26,122,60,.3);
            transition: transform .15s, box-shadow .2s;
            position: relative;
            overflow: hidden;
        }

        .btn-login::after {
            content: '';
            position: absolute;
            inset: 0;
            background: rgba(255,255,255,0);
            transition: background .2s;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 28px rgba(26,122,60,.35);
        }
        .btn-login:hover::after { background: rgba(255,255,255,.06); }
        .btn-login:active { transform: translateY(0); }

        /* Footer text */
        .login-footer {
            text-align: center;
            margin-top: 20px;
            font-size: .78rem;
            color: var(--muted);
        }

        /* ── DESKTOP: tampilkan gambar di samping ── */
        @media (min-width: 769px) {
            body { padding: 24px; }

            .card-login {
                max-width: 860px;
                display: flex;
                border-radius: 28px;
            }

            .card-top {
                flex: 1;
                border-radius: 28px 0 0 28px;
                padding: 60px 40px;
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
            }

            .card-top-curve { display: none; }

            .character-wrap {
                width: 140px; height: 140px;
            }
            .character-wrap img { width: 100px; height: 100px; }

            .card-top h2  { font-size: 1.9rem; }

            .card-bottom {
                flex: 1;
                padding: 48px 44px;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }
        }

        /* ── HP kecil ──────────────────────────── */
        @media (max-width: 420px) {
            body { padding: 0; align-items: flex-start; }
            .card-login {
                border-radius: 0;
                min-height: 100vh;
                box-shadow: none;
            }
            .card-bottom { padding: 28px 24px 40px; }
            .card-top { padding: 36px 24px 52px; }
        }
    </style>
</head>
<body>

<div class="card-login">

    {{-- ── TOP: Ilustrasi ───────────────────────── --}}
    <div class="card-top">

        {{-- Awan kiri --}}
        <div class="cloud-left">
            <svg class="cloud-svg" viewBox="0 0 80 50" fill="none">
                <ellipse cx="40" cy="35" rx="35" ry="15" fill="white" opacity=".9"/>
                <ellipse cx="28" cy="28" rx="18" ry="14" fill="white" opacity=".9"/>
                <ellipse cx="52" cy="26" rx="16" ry="12" fill="white" opacity=".9"/>
            </svg>
        </div>

        {{-- Awan kanan --}}
        <div class="cloud-right">
            <svg class="cloud-svg" viewBox="0 0 80 50" fill="none">
                <ellipse cx="40" cy="35" rx="35" ry="15" fill="white" opacity=".9"/>
                <ellipse cx="28" cy="28" rx="18" ry="14" fill="white" opacity=".9"/>
                <ellipse cx="52" cy="26" rx="16" ry="12" fill="white" opacity=".9"/>
            </svg>
        </div>

        {{-- Karakter / Logo --}}
        <div class="character-wrap">
            <img src="{{ asset('backend/img/logo/logosa.png') }}"
                 alt="Logo SMKSA"
                 onerror="this.parentElement.innerHTML='<div class=\'character-fallback\'>🏫</div>'">
        </div>

        <h2>Selamat Datang!</h2>
        <p>Sistem Inventaris SMKSA</p>

        {{-- Kurva putih bawah --}}
        <svg class="card-top-curve" viewBox="0 0 400 40" preserveAspectRatio="none">
            <path d="M0,40 C100,0 300,0 400,40 L400,40 L0,40 Z" fill="white"/>
        </svg>
    </div>

    {{-- ── BOTTOM: Form ──────────────────────────── --}}
    <div class="card-bottom">

        @if (session('error'))
            <div class="alert alert-danger">⚠️ {{ session('error') }}</div>
        @endif
        @if (session('success'))
            <div class="alert alert-success">✅ {{ session('success') }}</div>
        @endif

        <form action="{{ url('login') }}" method="POST">
            @csrf

            {{-- Username --}}
            <div class="input-group-custom">
                <label for="username">Username</label>
                <div class="input-wrap">
                    <span class="icon">👤</span>
                    <input type="text"
                           id="username"
                           name="username"
                           placeholder="Masukkan username"
                           value="{{ old('username') }}"
                           required
                           autocomplete="username">
                </div>
            </div>

            {{-- Password --}}
            <div class="input-group-custom">
                <label for="password">Password</label>
                <div class="input-wrap">
                    <span class="icon">🔒</span>
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Masukkan password"
                           required
                           autocomplete="current-password">
                    <button type="button" class="toggle-pw" onclick="togglePassword()" id="toggleBtn">
                        👁
                    </button>
                </div>
            </div>

            <button type="submit" class="btn-login">
                Masuk →
            </button>

        </form>

        <div class="login-footer">
            © {{ date('Y') }} SMKSA — Sistem Manajemen Inventaris Aset
        </div>

    </div>
</div>

<script>
function togglePassword() {
    var input = document.getElementById('password');
    var btn   = document.getElementById('toggleBtn');
    if (input.type === 'password') {
        input.type = 'text';
        btn.textContent = '🙈';
    } else {
        input.type = 'password';
        btn.textContent = '👁';
    }
}
</script>

</body>
</html>