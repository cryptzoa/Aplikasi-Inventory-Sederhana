-- ============================================
-- Inventory Management System - Sample Data
-- ============================================
-- Database: SQLite / MySQL Compatible
-- Created: 2025-12-19
-- Purpose: Sample data untuk testing & demo
-- ============================================

-- SAMPLE USERS
-- Password untuk semua user: "password123"
-- Hash: $2y$12$... (bcrypt)

INSERT INTO users (id, name, email, email_verified_at, password, created_at, updated_at) VALUES
(1, 'Admin User', 'admin@inventory.com', datetime('now'), '$2y$12$LQv3c1yqBWVHxkd0LHAkCOvEwMDYDxPUCgKhNyaAYRnEwVbWS3xCW', datetime('now'), datetime('now')),
(2, 'Rayhan Lubis', 'rayhan@example.com', datetime('now'), '$2y$12$LQv3c1yqBWVHxkd0LHAkCOvEwMDYDxPUCgKhNyaAYRnEwVbWS3xCW', datetime('now'), datetime('now')),
(3, 'Rovi Faliyono', 'rovi@example.com', datetime('now'), '$2y$12$LQv3c1yqBWVHxkd0LHAkCOvEwMDYDxPUCgKhNyaAYRnEwVbWS3xCW', datetime('now'), datetime('now')),
(4, 'Bintang', 'bintang@example.com', NULL, '$2y$12$LQv3c1yqBWVHxkd0LHAkCOvEwMDYDxPUCgKhNyaAYRnEwVbWS3xCW', datetime('now'), datetime('now')),
(5, 'Adel', 'adel@example.com', datetime('now'), '$2y$12$LQv3c1yqBWVHxkd0LHAkCOvEwMDYDxPUCgKhNyaAYRnEwVbWS3xCW', datetime('now'), datetime('now'));

-- ============================================

-- SAMPLE PRODUCTS (ITEMS)
-- Various products dengan owner yang berbeda

-- Electronics (owned by Admin)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_at) VALUES
(1, 1, 'Laptop ASUS ROG Strix G15', 15000000, 10, 'Gaming laptop dengan processor Intel Core i7-12700H, RTX 4060 8GB, RAM 16GB DDR5, SSD 512GB NVMe. Layar 15.6" FHD 144Hz. Cocok untuk gaming dan content creation.', datetime('now', '-30 days'), datetime('now', '-2 days')),
(2, 1, 'Monitor LG UltraGear 27"', 4500000, 15, 'Monitor gaming IPS 27 inch QHD (2560x1440), refresh rate 165Hz, response time 1ms, support G-Sync dan FreeSync. Ideal untuk competitive gaming.', datetime('now', '-25 days'), datetime('now', '-1 day')),
(3, 1, 'Keyboard Mechanical Keychron K8', 1200000, 25, 'Wireless mechanical keyboard dengan hot-swappable switches, backlight RGB, compatible dengan Mac dan Windows. Gateron Brown switches untuk typing yang nyaman.', datetime('now', '-20 days'), datetime('now')),
(4, 1, 'Mouse Logitech G Pro X Superlight', 1800000, 20, 'Ultra-lightweight wireless gaming mouse (63g), sensor HERO 25K, battery life 70 jam. Favorit para pro player esports.', datetime('now', '-15 days'), datetime('now'));

-- Office Supplies (owned by John)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_at) VALUES
(5, 2, 'Printer Canon PIXMA G3020', 2500000, 8, 'All-in-one printer dengan sistem tangki tinta, print/scan/copy, wireless connectivity. Hemat tinta untuk kebutuhan printing volume tinggi.', datetime('now', '-28 days'), datetime('now', '-5 days')),
(6, 2, 'Kursi Kantor Ergonomis Sihoo M57', 2200000, 12, 'Kursi ergonomis dengan full mesh, adjustable lumbar support, headrest, dan armrest 3D. Mendukung postur kerja yang sehat.', datetime('now', '-22 days'), datetime('now', '-3 days')),
(7, 2, 'Meja Kerja Standing Desk FlexiSpot E7', 6500000, 5, 'Electric standing desk dengan dual motor, adjustable height 58-123cm, desktop size 140x70cm. Memory preset untuk 4 posisi ketinggian.', datetime('now', '-18 days'), datetime('now'));

-- Gadgets (owned by Jane)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_at) VALUES
(8, 3, 'Smartphone Samsung Galaxy S24 Ultra', 18000000, 7, 'Flagship smartphone dengan Snapdragon 8 Gen 3, RAM 12GB, storage 256GB, layar Dynamic AMOLED 6.8" 120Hz, kamera 200MP, S-Pen built-in.', datetime('now', '-26 days'), datetime('now', '-4 days')),
(9, 3, 'Tablet Apple iPad Pro 11" M2', 13000000, 6, 'Tablet premium dengan chip M2, layar Liquid Retina 11", storage 128GB, support Apple Pencil Gen 2 dan Magic Keyboard.', datetime('now', '-24 days'), datetime('now', '-6 days')),
(10, 3, 'Smartwatch Apple Watch Series 9', 7500000, 10, 'Smartwatch dengan display always-on Retina, S9 chip, blood oxygen sensor, ECG, sleep tracking, fitness tracking lengkap.', datetime('now', '-19 days'), datetime('now', '-2 days'));

-- Audio Equipment (owned by Bob)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_data) VALUES
(11, 4, 'Headphone Sony WH-1000XM5', 4800000, 14, 'Premium noise-cancelling headphone dengan ANC terbaik di kelasnya, battery 30 jam, sound quality superior, nyaman untuk travel.', datetime('now', '-27 days'), datetime('now', '-1 day')),
(12, 4, 'Earbuds Jabra Elite 85t', 2800000, 18, 'True wireless earbuds dengan ANC, sound customization via app, battery 5.5 jam (25 jam dengan case), IPX4 water resistant.', datetime('now', '-21 days'), datetime('now')),
(13, 4, 'Speaker JBL Charge 5', 2200000, 22, 'Portable Bluetooth speaker, IP67 waterproof, battery 20 jam, powerbank function, PartyBoost untuk connect multiple speakers.', datetime('now', '-16 days'), datetime('now'));

-- Camera & Photography (owned by Alice)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_at) VALUES
(14, 5, 'Kamera Mirrorless Sony A7 IV', 32000000, 4, 'Full-frame mirrorless camera 33MP, 4K 60fps video, sensor stabilization 5-axis, autofocus real-time tracking. Kit dengan lensa 28-70mm.', datetime('now', '-29 days'), datetime('now', '-7 days')),
(15, 5, 'Lensa Sony FE 24-70mm f/2.8 GM II', 28000000, 3, 'Lensa zoom profesional dengan aperture f/2.8 konstan, optical quality superior, fast autofocus, untuk landscape dan portrait.', datetime('now', '-23 days'), datetime('now', '-5 days')),
(16, 5, 'Tripod Manfrotto Befree Advanced', 3500000, 9, 'Carbon fiber tripod, compact travel design, max height 150cm, max load 8kg, quick release plate, ball head.', datetime('now', '-17 days'), datetime('now', '-3 days')),
(17, 5, 'DJI Mavic 3 Pro Drone', 35000000, 2, 'Professional drone dengan 3 kamera (Hasselblad 20MP, telephoto 12MP, wide 12MP), flight time 43 menit, obstacle sensing 360°.', datetime('now', '-14 days'), datetime('now'));

-- Networking Equipment (owned by Admin)
INSERT INTO products (id, user_id, name, price, stock, description, created_at, updated_at) VALUES
(18, 1, 'Router TP-Link Archer AX6000', 3200000, 11, 'WiFi 6 router dengan kecepatan 6 Gbps, 8 antena, 2.5G WAN port, USB 3.0, MU-MIMO, OFDMA. Coverage hingga 350m².', datetime('now', '-12 days'), datetime('now', '-1 day')),
(19, 1, 'Switch TP-Link TL-SG1024D 24-Port', 1500000, 13, 'Gigabit switch 24 port, plug and play, metal case, fanless design untuk operasi silent. Cocok untuk kantor kecil.', datetime('now', '-10 days'), datetime('now')),
(20, 1, 'UPS APC Back-UPS 1500VA', 2800000, 8, 'Uninterruptible Power Supply dengan battery backup, 8 outlets, surge protection, AVR, USB monitoring. Runtime 30 menit.', datetime('now', '-8 days'), datetime('now'));

-- ============================================
-- SUMMARY
-- ============================================
-- Total Users: 5
-- Total Products: 20
-- 
-- User Distribution:
-- - Admin User (id=1): 8 products (Electronics + Networking)
-- - Rayhan Lubis (id=2): 3 products (Office Supplies)
-- - Rovi Faliyono (id=3): 3 products (Gadgets)
-- - Bintang (id=4): 3 products (Audio Equipment)
-- - Adel (id=5): 4 products (Camera & Photography)
--
-- Default Password: "password123" (hashed dengan bcrypt)
-- ============================================

-- CARA IMPORT:
-- SQLite:
--   1. sqlite3 database/database.sqlite < database/schema.sql
--   2. sqlite3 database/database.sqlite < database/seed.sql
--
-- MySQL:
--   1. mysql -u root -p inventory_db < database/schema.sql
--   2. mysql -u root -p inventory_db < database/seed.sql
-- ============================================
