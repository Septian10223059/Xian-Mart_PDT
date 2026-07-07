# Buat Struktur File Sistem
xianmart-pdt/
│
├── docker-compose.yml
│
├── nginx/
│   └── nginx.conf
│
├── postgres/
│   ├── pusat/
│   │      └── init.sql
│   │
│   ├── tasik/
│   │      └── init.sql
│   │
│   └── bandung/
│          └── init.sql
│
├── redis/
│   ├── master.conf
│   └── replica.conf
│
├── mongodb/
│      └── init-replica.js
│
├── app/
│
└── README.md

# Langkah-langkah horizontal Fragmentation
Horizontal fragmen yaitu data transaksi hanya berada di node masing masing cabang, transaksi tasik ada di node tasik, transaksi bandung ada di node bandung. Jadi nantinya setiap node cabang bisa melakukan operasi baca dan tulis secara mandiri tanpa ketergantungan ke pusat.

// Cara cek fragmentation
1. Masuk ke node tasik
docker exec -it pg-tasik psql -U admin_tasik -d xianmart_tasik
2. cek data
SELECT * FROM produk; kemudian SELECT * FROM penjualan_cabang;
3. Pastikan muncul 3 transaksi Tasik.
4. Untuk node lainnya juga sama
docker exec -it pg-bandung psql -U admin_bandung -d xianmart_bandung

docker exec -it pg-pusat psql -U admin_pusat -d xianmart_pusat

# PostgreSQL FDW (Foreign Data Wrapper).
1. Buat sebuah file di node pusat dengan nama 02-fdw.sql
    File ini digunakan agar file pusat itu bisa mengenali node tasik dan bandung.
2. Buat sebuah file 03-foreign-table.sql 
    Dibuat dengan tujuan agar node pusat itu mempunyai tabel virtual buat transaksi tasik dan transaksi bandung. Namun sebenarnya dia itu hanya membaca saja.
3. Buat sebuah file dengan nama 04-view.sql
    Disini menggunakan Union All karena tidak ingin PostgreSQL melakukan pengecekan duplikasi.

    // Karena SQL yang ditambahkan gak akan otomatis dijalankan maka perlu Masuk ke PostgreSQL Pusat
    docker exec -it pg-pusat psql -U admin_pusat -d xianmart_pusat

 // Jalankan fdw.sql
    \i /docker-entrypoint-initdb.d/02-fdw.sql

// Jalankan Foreign-table.sql
    \i /docker-entrypoint-initdb.d/03-foreign-table.sql

// jalankan view.sql
    \i /docker-entrypoint-initdb.d/04-view.sql

# Sekarang kita Uji satu satu
SELECT * FROM transaksi_tasik;
SELECT * FROM transaksi_bandung;
SELECT * FROM laporan_global;
Nah yang ketiga ini jadi kedua node itu bisa dilihat secara langsung/ digabung langsung di node pusat.

# Triger PEngurangan Stok Otomatis
Jadi maksudnya ketika kasir menginput transaksi ke databse cabang maka triger akan aktif dan stok akan otomatis berkurang tapi node pusat tidak terlibat.

// Di folder tasik tambahkan file dengan nama triger.sql dan di bandung juga
    Setelah dibuat kita jalankan triger:
1. Masuk ke tasik
docker exec -it pg-tasik psql -U admin_tasik -d xianmart_tasik
// Lalu
\i /docker-entrypoint-initdb.d/03-trigger.sql

2. Masuk ke Bandung
docker exec -it pg-bandung psql -U admin_bandung -d xianmart_bandung
// Lalu
\i /docker-entrypoint-initdb.d/03-trigger.sql

3. Sekarang Uji triger
    kita tampilkan dulu tabel produknya.
    SELECT * FROM produk;
    lalu tambahkan transaksi baru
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
(
'TSK004',
1,
'Indomie Goreng',
'Makanan',
10,
3500,
35000,
'Yanto'
);

# Pembuktian Replikasi redis master 
kita tes dulu dengan:
docker exec -it redis-master redis-cli
ketik Ping maka akan dijawab pong.
sekarang masukkan data:
SET test "XianMart"
lalu: GET test
maka outputnya akan "XianMart"

# Pembuktian Replikasi redis replica
Masuk ke redis replica:
docker exec -it redis-replica redis-cli
cek dengan SQL : GET test
Jika hasilnya sama dengan redis master, maka replikasi telah berhasil.

# Cek role Master
INFO replication
Harus muncul role: master

# Cek role Replika
INFO replication
Harus muncul role: slave

# Mengetes read only untuk redis replica
SET abc 123
Harus muncul Read only karena dengan itu replica tuu hanya menerima sinkronisasi dari redis master.

# Mongo primary-Secondary
1. Masuk ke mongo primary
    docker exec -it mongo-primary mongosh
2. Gunakan database
    use xianmart
3. Simpan log transaksi
    db.log_transaksi.insertOne({
    kode_transaksi:"TSK004",
    kasir:"Septian",
    aktivitas:"Penjualan Berhasil",
    total:35000,
    waktu:new Date()
})

4. Masuk ke secondary
    docker exec -it mongo-secondary mongosh
5. Jalankan rs.secondaryOk()
6. jalankan use xianmart
7. jalankan db.log_transaksi.find().pretty()
8. Harus muncul data transaksi dari primary

# Mongo Failover
Yaitu ketika mongo primary dimatikan atau mengalami gangguan maka akan otomatis mongo secondary akan membackup menjadi primary.