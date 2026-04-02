<?php

namespace App\Http\Controllers;

use App\Models\PegawaiModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class PegawaiController extends Controller
{
    public function index(Request $request)
    {
        $nip = $request->get('nip');
        $q = $request->get('q');

        $query = PegawaiModel::where('aktif', 'y');
        
        if ($nip) {
            $query->where('nip_pegawai', 'like', '%' . strtolower($nip) . '%');
        }
        
        if ($q) {
            $query->where('nama_pegawai', 'like', '%' . strtolower($q) . '%');
        }
        
        $pegawai = $query->get();

        return view('index', [
            'page' => 'pegawai.pegawai',
            'pegawais' => $pegawai
        ]);
    }

    public function tambah()
    {
        return view('index', [
            'page' => 'pegawai.tambah-pegawai'
        ]);
    }

    public function post_tambah(Request $request)
    {
        $pegawai = PegawaiModel::where('nip_pegawai', $request->nip_pegawai)->first();
        
        if ($pegawai) {
            return back()->withInput()->with('error', 'NIP sudah terpakai oleh pegawai ' . $pegawai->nama_pegawai . '!');
        }
        
        PegawaiModel::create([
            'nip_pegawai' => $request->nip_pegawai,
            'nama_pegawai' => $request->nama_pegawai,
            'no_telepon' => $request->no_telepon,
            'jenis_kelamin' => $request->jk,
            'status' => $request->status,
            'username' => strtolower($request->username),
            'password' => Hash::make($request->password),
            'created_at' => now(),
        ]);
        
        return redirect()->route('pegawai.pegawai')->with('success', 'Pegawai berhasil ditambah');
    }

    public function edit($id)
    {
        $pegawai = PegawaiModel::where('nip_pegawai', $id)->first();
        
        return view('index', [
            'page' => 'pegawai.edit-pegawai',
            'pegawai' => $pegawai
        ]);
    }

    public function post_edit($id, Request $request)
    {
        $pegawai = PegawaiModel::find($id);
        
        if (!$pegawai) {
            return back()->withInput()->with('error', 'Pegawai tidak ditemukan!');
        }

        $data_pegawai = [
            'nama_pegawai' => $request->nama_pegawai,
            'no_telepon' => $request->no_telepon,
            'jenis_kelamin' => $request->jk,
            'status' => (session('userdata')['status'] == 'ADMIN') ? $request->status : 'USER',
            'updated_at' => now(),
        ];

        if ($request->password) {
            $data_pegawai['password'] = Hash::make($request->password);
        }

        $pegawai->update($data_pegawai);
        
        return redirect()->route('pegawai.pegawai')->with('success', 'Pegawai berhasil diedit');
    }

    public function delete($id)
    {
        $pegawai = PegawaiModel::find($id);
        
        if (!$pegawai) {
            return back()->withInput()->with('error', 'Pegawai tidak ditemukan!');
        }
        
        $pegawai->update(['aktif' => 't']);
        
        return redirect()->route('pegawai.pegawai');
    }
}
