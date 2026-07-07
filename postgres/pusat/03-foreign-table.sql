--------------------------------------------------------
-- FOREIGN TABLE TASIK
--------------------------------------------------------

CREATE FOREIGN TABLE transaksi_tasik (
    id INT,
    kode_transaksi VARCHAR(30),
    produk_id INT,
    nama_barang VARCHAR(100),
    kategori VARCHAR(50),
    jumlah INT,
    harga_satuan NUMERIC(12,2),
    total_harga NUMERIC(12,2),
    kasir VARCHAR(50),
    cabang VARCHAR(30),
    waktu_transaksi TIMESTAMP
)
SERVER server_tasik
OPTIONS (
    schema_name 'public',
    table_name 'penjualan_cabang'
);

--------------------------------------------------------
-- FOREIGN TABLE BANDUNG
--------------------------------------------------------

CREATE FOREIGN TABLE transaksi_bandung (
    id INT,
    kode_transaksi VARCHAR(30),
    produk_id INT,
    nama_barang VARCHAR(100),
    kategori VARCHAR(50),
    jumlah INT,
    harga_satuan NUMERIC(12,2),
    total_harga NUMERIC(12,2),
    kasir VARCHAR(50),
    cabang VARCHAR(30),
    waktu_transaksi TIMESTAMP
)

SERVER server_bandung
OPTIONS (
    schema_name 'public',
    table_name 'penjualan_cabang'
);