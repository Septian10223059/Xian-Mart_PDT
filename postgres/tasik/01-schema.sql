-- ===========================================
-- DATABASE CABANG TASIKMALAYA
-- ===========================================

CREATE TABLE penjualan_cabang (
    id SERIAL PRIMARY KEY,
    kode_transaksi VARCHAR(30) UNIQUE NOT NULL,
    produk_id INT NOT NULL,
    nama_barang VARCHAR(100) NOT NULL,
    kategori VARCHAR(50),
    jumlah INT NOT NULL CHECK (jumlah > 0),
    harga_satuan NUMERIC(12,2) NOT NULL CHECK (harga_satuan > 0),
    total_harga NUMERIC(12,2) NOT NULL,
    kasir VARCHAR(50) NOT NULL,
    cabang VARCHAR(30) DEFAULT 'Tasikmalaya',
    waktu_transaksi TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-----------------------------------------------------

CREATE TABLE produk (
    id SERIAL PRIMARY KEY,
    kode_produk VARCHAR(20) UNIQUE,
    nama_produk VARCHAR(100),
    kategori VARCHAR(50),
    stok INT,
    harga NUMERIC(12,2)
);

-----------------------------------------------------

CREATE INDEX idx_transaksi
ON penjualan_cabang(kode_transaksi);

CREATE INDEX idx_produk
ON produk(kode_produk);