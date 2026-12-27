-- Keep one row per sale line. Each lookup uses a primary key.
CREATE TABLE analisis_penjualan AS
SELECT
    pj.tanggal,
    pj.jumlah_barang,
    pj.harga,
    pj.lini,
    pl.nama AS nama_toko,
    pl.cabang_sales AS kota,
    pl."group",
    b.nama_barang,
    b.kemasan
FROM penjualan AS pj
LEFT JOIN pelanggan AS pl ON pj.id_customer = pl.id_customer
LEFT JOIN barang AS b ON pj.id_barang = b.kode_barang;
