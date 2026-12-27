-- Run in psql from the directory containing the three input CSV files.
\set ON_ERROR_STOP on
BEGIN;

CREATE TABLE penjualan (
    id_distributor VARCHAR(255),
    id_cabang VARCHAR(255),
    id_invoice VARCHAR(255),
    tanggal DATE,
    id_customer VARCHAR(255),
    id_barang VARCHAR(255),
    jumlah_barang INT,
    unit VARCHAR(255),
    harga DECIMAL,
    mata_uang VARCHAR(10),
    brand_id VARCHAR(255),
    lini VARCHAR(255)
);

\copy penjualan FROM 'penjualan.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE pelanggan (
    id_customer VARCHAR(255) PRIMARY KEY,
    "level" VARCHAR(255),
    nama VARCHAR(255),
    id_cabang_sales VARCHAR(255),
    cabang_sales VARCHAR(255),
    id_group VARCHAR(255),
    "group" VARCHAR(255)
);

\copy pelanggan FROM 'pelanggan.csv' WITH (FORMAT csv, HEADER true)

CREATE TABLE barang (
    kode_barang VARCHAR(255) PRIMARY KEY,
    sektor VARCHAR(255),
    nama_barang VARCHAR(255),
    tipe VARCHAR(255),
    nama_tipe VARCHAR(255),
    kode_lini INT,
    lini VARCHAR(255),
    kemasan VARCHAR(255)
);

\copy barang FROM 'barang.csv' WITH (FORMAT csv, HEADER true)

\ir query_datamart_for_dashboard.sql
COMMIT;
