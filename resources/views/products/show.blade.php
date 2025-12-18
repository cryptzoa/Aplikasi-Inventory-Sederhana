@extends('layouts.app')

@section('content')
<div class="max-w-4xl mx-auto bg-white shadow-lg rounded-lg overflow-hidden mt-6">
    
    <div class="bg-indigo-600 px-6 py-4 flex justify-between items-center">
        <h2 class="text-2xl font-bold text-white">{{ $product->name }}</h2>
        <span class="bg-white text-indigo-600 px-3 py-1 rounded-full text-sm font-bold shadow">
            Rp {{ number_format($product->price) }}
        </span>
    </div>

    <div class="p-6">
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            
            <div class="col-span-2">
                <label class="block text-gray-500 text-sm font-bold mb-2 uppercase tracking-wide">Deskripsi</label>
                <p class="text-gray-800 text-lg leading-relaxed bg-gray-50 p-4 rounded border border-gray-100">
                    {{ $product->description ?: 'Tidak ada deskripsi.' }}
                </p>
            </div>

            <div>
                <label class="block text-gray-500 text-sm font-bold mb-2 uppercase tracking-wide">Sisa Stok</label>
                <div class="flex items-center">
                    <span class="text-3xl font-bold text-gray-800">{{ $product->stock }}</span>
                    <span class="ml-2 text-gray-500">unit</span>
                </div>
            </div>

            <div>
                <label class="block text-gray-500 text-sm font-bold mb-2 uppercase tracking-wide">Diposting Oleh</label>
                <div class="flex items-center">
                    <div class="h-10 w-10 rounded-full bg-indigo-100 flex items-center justify-center text-indigo-600 font-bold mr-3">
                        {{ substr($product->user->name, 0, 1) }}
                    </div>
                    <div>
                        <p class="text-gray-900 font-semibold">{{ $product->user->name }}</p>
                        <p class="text-gray-500 text-xs">Pada {{ $product->created_at->format('d M Y, H:i') }}</p>
                    </div>
                </div>
            </div>

        </div>

        <div class="mt-8 pt-6 border-t border-gray-100 flex justify-between items-center">
            <a href="{{ route('products.index') }}" class="text-gray-600 hover:text-indigo-600 font-medium transition duration-150">
                &larr; Kembali ke Daftar
            </a>

            @if(Auth::id() == $product->user_id)
                <div class="flex space-x-3">
                    <a href="{{ route('products.edit', $product->id) }}" class="bg-yellow-500 hover:bg-yellow-600 text-white font-bold py-2 px-4 rounded shadow transition duration-150">
                        Edit Barang
                    </a>
                    </div>
            @endif
        </div>
    </div>
</div>
@endsection