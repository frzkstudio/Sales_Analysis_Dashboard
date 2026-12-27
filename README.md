# Kimia Farma sales dashboard

[Open the Looker Studio dashboard](https://lookerstudio.google.com/reporting/8b42f3cf-49fc-43fa-903c-c5e4964d16a7/page/KTvdD) · [Data mart query](query_datamart_for_dashboard.sql) · [Portfolio](https://github.com/frzkstudio/portofolio)

The SQL prepares a sales table for exploring units sold by date, customer, city, product line and packaging. Each row represents one input sales line.

## Building the data mart

Use a fresh PostgreSQL database and the `psql` client. The original CSV files are external. Each file needs a header and columns in the order defined in [the import script](query_input_data.sql).

| Local input | Contents | Lookup key |
|---|---|---|
| `penjualan.csv` | Invoice lines, quantities and prices | Customer and product IDs |
| `pelanggan.csv` | Store, branch and customer group | `id_customer` |
| `barang.csv` | Product and packaging | `kode_barang` |

From the repository root, with the three files alongside the scripts, run the following command against an empty database named `sales_demo`.

```sh
psql -d sales_demo -f query_input_data.sql
```

The script imports the CSV files and runs the data mart query in one transaction. Identifiers are stored as text to preserve leading zeros. Joining on the customer ID avoids multiplying a sale across every store in the same branch. Left joins keep unmatched sales visible for review.

## Check row counts

```sql
SELECT
    (SELECT COUNT(*) FROM penjualan) AS input_lines,
    COUNT(*) AS dashboard_lines,
    COUNT(*) FILTER (WHERE nama_toko IS NULL) AS missing_store_names,
    COUNT(*) FILTER (WHERE nama_barang IS NULL) AS missing_product_names
FROM analisis_penjualan;
```

The two line counts should agree. Check missing names against the source identifiers before grouping by store or product. The hosted report has its own data connection and does not refresh from this local example.
