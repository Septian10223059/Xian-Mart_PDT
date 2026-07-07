-------------------------------------------------------
-- FUNCTION MENGURANGI STOK
-------------------------------------------------------

CREATE OR REPLACE FUNCTION kurangi_stok()
RETURNS TRIGGER
LANGUAGE plpgsql
AS

$$
BEGIN
    UPDATE produk
    SET stok = stok - NEW.jumlah
    WHERE id = NEW.produk_id;
    RETURN NEW;
END;
$$;

-------------------------------------------------------
-- TRIGGER
-------------------------------------------------------

CREATE TRIGGER trg_kurangi_stok
AFTER INSERT
ON penjualan_cabang
FOR EACH ROW
EXECUTE FUNCTION kurangi_stok();