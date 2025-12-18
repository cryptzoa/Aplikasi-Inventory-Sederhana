## ‍💻 Info Mahasiswa

**Nama**: Rayhan Soeangkupon Lubis  
**NIM**: 2025806013
**Kelas**: Teknologi Informasi 2
**Semester**: 2  
**Mata Kuliah**: Pemrograman Dasar 2 
**Dosen**: Rintis Mardika Sunarto S.Kom, M.Kom

---

# 📦 Aplikasi Inventory Sederhana

Aplikasi manajemen barang berbasis web menggunakan Laravel. Dibuat untuk tugas mata kuliah Pemrograman Web.

---

## 🎯 Tujuan Tugas

Membuat aplikasi CRUD sederhana dengan:

-   User bisa register dan login
-   User yang login bisa tambah/edit/hapus barang miliknya sendiri
-   Semua orang bisa lihat daftar barang
-   Ada fitur search dan pagination
-   Keamanan aplikasi terjaga (no SQL injection, XSS, dll)

---

## ✨ Fitur Aplikasi

### 1. User Management

-   ✅ Register akun baru
-   ✅ Login & Logout
-   ✅ Password otomatis di-hash (aman di database)

### 2. Kelola Barang (CRUD)

-   ✅ **Tambah barang** - Khusus user yang sudah login
-   ✅ **Lihat daftar** - Semua orang bisa lihat (guest juga)
-   ✅ **Edit barang** - Cuma pemilik barang yang bisa edit
-   ✅ **Hapus barang** - Cuma pemilik barang yang bisa hapus
-   ✅ **Detail barang** - Lihat info lengkap barang

### 3. Fitur Tambahan

-   ✅ Search barang by nama
-   ✅ Pagination (5 barang per halaman)
-   ✅ Validation form (semua input dicek)

---

## 🛠️ Teknologi yang Dipakai

-   **PHP 8.2** - Bahasa pemrograman
-   **Laravel 12** - Framework PHP
-   **MySQL** - Database
-   **Tailwind CSS** - Styling biar cantik
-   **Laravel Breeze** - Authentication (built-in Laravel)

---

## 💻 Cara Install & Jalanin

### Yang Harus Udah Ada:

-   PHP 8.2 atau lebih baru
-   Composer (untuk install Laravel)
-   Node.js & NPM (untuk compile CSS)
-   MySQL (XAMPP, MAMP, atau MySQL standalone)

### Langkah-Langkah:

```bash
# 1. Clone atau extract project
cd inventory-app

# 2. Install dependencies
composer install
npm install

# 3. Setup environment
cp .env.example .env
php artisan key:generate

# 4. Bikin database MySQL
# Buka MySQL (via phpMyAdmin atau terminal):
# CREATE DATABASE inventory_db;

# 5. Setting database di file .env
# DB_CONNECTION=mysql
# DB_HOST=127.0.0.1
# DB_PORT=3306
# DB_DATABASE=inventory_db
# DB_USERNAME=root
# DB_PASSWORD=

# 6. Jalankan migration (bikin tabel)
php artisan migrate

# 7. (Optional) Isi sample data
# Import database/seed.sql ke MySQL
# Atau langsung register dan input manual

# 8. Build CSS
npm run build

# 9. Jalankan server
php artisan serve
# Buka browser: http://localhost:8000
```

Selesai! Aplikasi udah jalan di `localhost:8000` 🎉

---

## 📁 Struktur File

```
inventory-app/
├── app/
│   ├── Http/Controllers/
│   │   ├── ProductController.php    → Logic CRUD barang
│   │   └── Auth/                    → Logic login/register
│   └── Models/
│       ├── Product.php              → Model barang
│       └── User.php                 → Model user
├── database/
│   ├── migrations/                  → Schema database
│   ├── schema.sql                   → SQL schema (tugas)
│   └── seed.sql                     → Sample data (tugas)
├── resources/views/
│   └── products/
│       ├── index.blade.php          → Halaman daftar barang
│       ├── create.blade.php         → Form tambah barang
│       ├── edit.blade.php           → Form edit barang
│       └── show.blade.php           → Detail barang
├── routes/
│   └── web.php                      → Routing URL
└── tests/                           → Testing 
```

---

## 🔒 Keamanan (Penting!)

Aplikasi ini udah apply security basics yang diminta:

### 1. **Password Di-Hash**

```php
// Password TIDAK disimpan plain text
// Contoh di database: $2y$12$LQv3c1yq... (hasil hash)
Hash::make($password);
```

### 2. **SQL Injection Protection**

```php
// Pakai Eloquent ORM, otomatis aman
Product::where('name', 'like', '%' . $search . '%')->get();
```

### 3. **XSS Protection**

```blade
{{-- Blade otomatis escape HTML --}}
{{ $product->name }}  <!-- Safe! -->
```

### 4. **CSRF Protection**

```blade
{{-- Semua form ada token CSRF --}}
<form method="POST">
    @csrf  <!-- Laravel auto validate -->
</form>
```

### 5. **Authorization**

```php
// Cek ownership sebelum edit/delete
if ($user->id !== $product->user_id) {
    abort(403); // Forbidden!
}
```

Lengkapnya bisa baca file **SECURITY.md** 👈

---

## 🧪 Testing

Aplikasi udah ada automated testing

```bash
# Jalankan semua test
php artisan test

# Hasilnya:
# ✓ 37 tests passed
```

Test yang ada:

-   Authentication (register, login, logout)
-   CRUD products (create, read, update, delete)
-   Authorization (owner-only edit/delete)
-   Search functionality

---

## ✅ Checklist Tugas

### 1. Spesifikasi Fungsional (30%)

-   [x] User management (register, login, logout)
-   [x] Password di-hash
-   [x] CRUD items
    -   [x] Create (login required)
    -   [x] Read (public)
    -   [x] Update (owner only)
    -   [x] Delete (owner only)
-   [x] Search & pagination
-   [x] Database migrations
-   [x] Prepared statements (Eloquent ORM)
-   [x] CSRF tokens
-   [x] Input validation

### 2. Security (25%)

-   [x] Password hashing (`bcrypt`)
-   [x] Prepared statements (PDO via Eloquent)
-   [x] Session regeneration saat login
-   [x] CSRF protection
-   [x] XSS prevention (Blade escaping)

### 3. Code Quality (15%)

-   [x] MVC structure (Laravel)
-   [x] Code modular & rapi
-   [x] Easy to understand

### 4. Database (10%)

-   [x] `schema.sql` tersedia
-   [x] `seed.sql` tersedia (sample data)

### 5. Dokumentasi (10%)

-   [x] README lengkap
-   [x] Cara install & run

### 6. Bonus (10%)

-   [x] Unit testing (PHPUnit)
-   [x] 37 tests passed

**Total: 100%** ✅

---

## 📝 Catatan Pengerjaan


-   Laravel Breeze udah sediain authentication, tinggal pakai
-   Eloquent ORM bikin query database jadi simple
-   Blade template udah auto-escape, ga perlu worry XSS

---


## 📚 Referensi

Sumber belajar yang dipake:

-   [Laravel Documentation](https://laravel.com/docs) - Official docs
-   [Laracasts](https://laracasts.com) - Video tutorials
-   Stack Overflow - Troubleshooting
-   YouTube tutorials Laravel pemula

---

## 🙏 Terima Kasih

**⭐ Catatan**: Ini aplikasi tugas kuliah untuk pembelajaran. Kalau ada bug atau improvement ideas, feel free to discuss!
