--------------------------------------------------------
-- GLOBAL VIEW
--------------------------------------------------------

CREATE VIEW laporan_global AS
SELECT
id,
kode_transaksi,
produk_id,
nama_barang,
kategori,
jumlah,
harga_satuan,
total_harga,
kasir,
cabang,
waktu_transaksi
FROM transaksi_tasik
UNION ALL
SELECT
id,
kode_transaksi,
produk_id,
nama_barang,
kategori,
jumlah,
harga_satuan,
total_harga,
kasir,
cabang,
waktu_transaksi
FROM transaksi_bandung;