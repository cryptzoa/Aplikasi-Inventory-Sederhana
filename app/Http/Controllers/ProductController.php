<?php

namespace App\Http\Controllers;

use App\Models\Product; 
use Illuminate\Http\Request;

class ProductController extends Controller
{
    // MENAMPILKAN DATA (READ)
    public function index(Request $request)
    {
        $query = Product::with('user'); // Ambil data user

        // Logika Search
        if ($request->has('search')) {
            $query->where('name', 'like', '%' . $request->search . '%');
        }

        $products = $query->latest()->paginate(5);
    
        return view('products.index', compact('products'));
    }

    // MENAMPILKAN FORM TAMBAH BARANG
    public function create()
    {
        return view('products.create');
    }

    // PROSES SIMPAN DATA (STORE)
    public function store(Request $request)
    {
        // Validasi input 
        $request->validate([
            'name' => 'required',
            'price' => 'required|numeric',
            'stock' => 'required|numeric',
            'description' => 'required',
        ]);

        // Simpan ke database
        $request->user()->products()->create($request->all());

        // Balik ke halaman utama + kasih notif
        return redirect()->route('products.index')->with('success', 'Barang berhasil dibuat!');
    }

    // MENAMPILKAN FORM EDIT
    public function edit(Product $product)
    {
        return view('products.edit', compact('product'));
    }

    // PROSES UPDATE DATA
    public function update(Request $request, Product $product)
    {
        // Validasi lagi
        $request->validate([
            'name' => 'required',
            'price' => 'required|numeric',
            'stock' => 'required|numeric',
            'description' => 'required',
        ]);
        if ($request->user()->id !== $product->user_id) {
            return redirect()->route('products.index')->with('error', 'Anda tidak berhak mengedit data ini!');
        }
        // Update data
        $product->update($request->all());

        // Balik ke home
        return redirect()->route('products.index')
                        ->with('success', 'Barang berhasil diupdate!');
    }

    // HAPUS DATA
    public function destroy(Product $product)
    {
        if (request()->user()->id !== $product->user_id) {
            abort(403, 'Dilarang menghapus barang orang lain!');
        }
        $product->delete();

        return redirect()->route('products.index')
                        ->with('success', 'Barang berhasil dihapus!');
    }
    
    public function show(Product $product)
    {
        return view('products.show', compact('product'));
    }
}