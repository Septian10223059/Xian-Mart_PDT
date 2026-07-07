--------------------------------------------------------
-- MEMBUAT KONEKSI KE DATABASE TASIK
--------------------------------------------------------

CREATE SERVER server_tasik
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    host 'pg-tasik',
    dbname 'xianmart_tasik',
    port '5432'
);

--------------------------------------------------------
-- USER MAPPING TASIK
--------------------------------------------------------

CREATE USER MAPPING FOR CURRENT_USER
SERVER server_tasik
OPTIONS (
    user 'admin_tasik',
    password 'tasik123'
);

--------------------------------------------------------
-- MEMBUAT KONEKSI KE DATABASE BANDUNG
--------------------------------------------------------

CREATE SERVER server_bandung
FOREIGN DATA WRAPPER postgres_fdw
OPTIONS (
    host 'pg-bandung',
    dbname 'xianmart_bandung',
    port '5432'
);

--------------------------------------------------------
-- USER MAPPING BANDUNG
--------------------------------------------------------

CREATE USER MAPPING FOR CURRENT_USER
SERVER server_bandung

OPTIONS (
    user 'admin_bandung',
    password 'bandung123'
);