-----------------------------------------------------
-- DATA PRODUK
-----------------------------------------------------

INSERT INTO produk
(kode_produk,nama_produk,kategori,stok,harga)
VALUES
('PR001','Indomie Goreng','Makanan',120,3500),
('PR002','Aqua 600ml','Minuman',200,4000),
('PR003','Teh Botol','Minuman',150,5000),
('PR004','Roma Kelapa','Snack',80,2500);

-----------------------------------------------------
-- DATA TRANSAKSI
-----------------------------------------------------

INSERT INTO penjualan_cabang
(
kode_transaksi,
produk_id,
nama_barang,
kategori,
jumlah,
harga_satuan,
total_harga,
kasir
)

VALUES
('TSK001',1,'Indomie Goreng','Makanan',2,3500,7000,'Andi'),
('TSK002',2,'Aqua 600ml','Minuman',3,4000,12000,'Andi'),
('TSK003',4,'Roma Kelapa','Snack',5,2500,12500,'Dewi');