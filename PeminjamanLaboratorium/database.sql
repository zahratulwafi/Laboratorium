CREATE DATABASE IF NOT EXISTS peminjaman_laboratorium
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE peminjaman_laboratorium;

CREATE TABLE IF NOT EXISTS laboratorium (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kode_laboratorium VARCHAR(20) NOT NULL UNIQUE,
    nama_laboratorium VARCHAR(100) NOT NULL,
    lokasi VARCHAR(100) NOT NULL,
    kapasitas INT NOT NULL,
    fasilitas TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO laboratorium
(kode_laboratorium, nama_laboratorium, lokasi, kapasitas, fasilitas)
VALUES
('LAB-001', 'Laboratorium Komputer', 'Gedung A Lantai 1', 30, 'Komputer, proyektor, AC'),
('LAB-002', 'Laboratorium Jaringan', 'Gedung A Lantai 2', 25, 'Router, switch, komputer')
ON DUPLICATE KEY UPDATE nama_laboratorium = VALUES(nama_laboratorium);
