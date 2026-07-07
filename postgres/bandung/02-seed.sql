INSERT INTO produk
(kode_produk,nama_produk,kategori,stok,harga)

VALUES
('PR005','Susu Ultra','Minuman',100,7500),
('PR006','Chitato','Snack',60,12000),
('PR007','Pulpy Orange','Minuman',90,8500),
('PR008','Beras Ramos 5Kg','Sembako',40,76000);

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
('BDG001',5,'Susu Ultra','Minuman',2,7500,15000,'Budi'),
('BDG002',6,'Chitato','Snack',1,12000,12000,'Rina'),
('BDG003',8,'Beras Ramos 5Kg','Sembako',1,76000,76000,'Rina');