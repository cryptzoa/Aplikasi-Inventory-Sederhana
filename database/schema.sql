-- ============================================
-- Inventory Management System - Database Schema
-- ============================================
-- Database: SQLite / MySQL Compatible
-- Created: 2025-12-19
-- Purpose: Schema untuk tugas W13-W14
-- ============================================

-- Table: users
-- Menyimpan data user yang registered
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,  -- BIGINT UNSIGNED AUTO_INCREMENT untuk MySQL
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    email_verified_at TIMESTAMP NULL,
    password VARCHAR(255) NOT NULL,
    remember_token VARCHAR(100) NULL,
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL
);

-- Index untuk performa login
CREATE INDEX idx_users_email ON users(email);

-- ============================================

-- Table: products (items sesuai requirement)
-- Menyimpan data barang/produk inventory
CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY AUTOINCREMENT,  -- BIGINT UNSIGNED AUTO_INCREMENT untuk MySQL
    user_id INTEGER NOT NULL,              -- BIGINT UNSIGNED untuk MySQL
    name VARCHAR(255) NOT NULL,            -- title/nama barang
    price INTEGER NOT NULL,                -- harga (dalam rupiah, integer)
    stock INTEGER NOT NULL,                -- jumlah stok
    description TEXT NULL,                 -- deskripsi barang
    created_at TIMESTAMP NULL,
    updated_at TIMESTAMP NULL,
    
    -- Foreign key constraint
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Index untuk search dan performa query
CREATE INDEX idx_products_user_id ON products(user_id);
CREATE INDEX idx_products_name ON products(name);
CREATE INDEX idx_products_created_at ON products(created_at);

-- ============================================

-- Table: password_reset_tokens
-- Untuk fitur reset password
CREATE TABLE IF NOT EXISTS password_reset_tokens (
    email VARCHAR(255) PRIMARY KEY,
    token VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NULL
);

CREATE INDEX idx_password_reset_email ON password_reset_tokens(email);

-- ============================================

-- Table: sessions
-- Menyimpan session data user
CREATE TABLE IF NOT EXISTS sessions (
    id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER NULL,                  -- BIGINT UNSIGNED untuk MySQL
    ip_address VARCHAR(45) NULL,
    user_agent TEXT NULL,
    payload TEXT NOT NULL,
    last_activity INTEGER NOT NULL
);

CREATE INDEX idx_sessions_user_id ON sessions(user_id);
CREATE INDEX idx_sessions_last_activity ON sessions(last_activity);

-- ============================================

-- Table: cache
-- Untuk caching data
CREATE TABLE IF NOT EXISTS cache (
    key VARCHAR(255) PRIMARY KEY,
    value TEXT NOT NULL,
    expiration INTEGER NOT NULL
);

CREATE INDEX idx_cache_expiration ON cache(expiration);

-- ============================================

-- Table: cache_locks
-- Untuk cache locking mechanism
CREATE TABLE IF NOT EXISTS cache_locks (
    key VARCHAR(255) PRIMARY KEY,
    owner VARCHAR(255) NOT NULL,
    expiration INTEGER NOT NULL
);

-- ============================================

-- Table: jobs
-- Untuk queue jobs (background processing)
CREATE TABLE IF NOT EXISTS jobs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,  -- BIGINT UNSIGNED AUTO_INCREMENT untuk MySQL
    queue VARCHAR(255) NOT NULL,
    payload TEXT NOT NULL,
    attempts INTEGER NOT NULL,
    reserved_at INTEGER NULL,
    available_at INTEGER NOT NULL,
    created_at INTEGER NOT NULL
);

CREATE INDEX idx_jobs_queue ON jobs(queue);

-- ============================================

-- Table: job_batches
-- Untuk batch processing
CREATE TABLE IF NOT EXISTS job_batches (
    id VARCHAR(255) PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    total_jobs INTEGER NOT NULL,
    pending_jobs INTEGER NOT NULL,
    failed_jobs INTEGER NOT NULL,
    failed_job_ids TEXT NOT NULL,
    options TEXT NULL,
    cancelled_at INTEGER NULL,
    created_at INTEGER NOT NULL,
    finished_at INTEGER NULL
);

-- ============================================

-- Table: failed_jobs
-- Menyimpan jobs yang gagal untuk retry
CREATE TABLE IF NOT EXISTS failed_jobs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,  -- BIGINT UNSIGNED AUTO_INCREMENT untuk MySQL
    uuid VARCHAR(255) UNIQUE NOT NULL,
    connection TEXT NOT NULL,
    queue TEXT NOT NULL,
    payload TEXT NOT NULL,
    exception TEXT NOT NULL,
    failed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_failed_jobs_uuid ON failed_jobs(uuid);

-- ============================================
-- NOTES:
-- ============================================
-- 1. Schema ini compatible dengan SQLite dan MySQL
-- 2. Untuk MySQL, ubah:
--    - INTEGER PRIMARY KEY AUTOINCREMENT → BIGINT UNSIGNED AUTO_INCREMENT
--    - INTEGER → BIGINT UNSIGNED (untuk foreign keys)
--    - TEXT → LONGTEXT (untuk payload fields)
-- 
-- 3. Tabel utama untuk requirement tugas:
--    - users: User management
--    - products: CRUD items (sesuai requirement 'items')
--
-- 4. Tabel pendukung Laravel:
--    - sessions: Session management
--    - cache: Caching
--    - jobs: Queue processing
--    - failed_jobs: Error handling
--    - password_reset_tokens: Reset password
-- ============================================
