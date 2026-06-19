<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ProductController;

// Mengarahkan URL utama ('/') langsung ke halaman daftar produk
Route::get('/', function () {
    return redirect()->route('products.index');
});

// Mendaftarkan semua route CRUD otomatis (index, create, store, edit, update, destroy)
Route::resource('products', ProductController::class);
