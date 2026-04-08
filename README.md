📊 Customer Behavior & Retention Analysis using SQL

1. Problem Statement

Perusahaan e-commerce ingin memahami perilaku pelanggan untuk meningkatkan retensi dan nilai pelanggan (customer lifetime value).

Tujuan analisis ini adalah:

* Mengidentifikasi pelanggan aktif dan tidak aktif
* Menentukan pelanggan loyal berdasarkan frekuensi pembelian
* Mengukur total dan rata-rata belanja per pelanggan
* Menentukan waktu terakhir pelanggan melakukan transaksi

2. Dataset

Dataset yang digunakan merupakan simulasi database e-commerce dengan tabel berikut:

* **customers** (customer_id, customer_name, email)
* **orders** (order_id, customer_id, order_date, total_amount)

Dataset disimpan dalam database SQL (MySQL / PostgreSQL / SQLite).

3. SQL Queries

```sql
-- 1. Tanggal terakhir customer belanja
SELECT customer_id,
       MAX(order_date) AS last_order
FROM orders
GROUP BY customer_id;

-- 2. Status customer (Active / Inactive)
SELECT customer_id,
       MAX(order_date) AS last_order,
       CASE
           WHEN MAX(order_date) >= DATE_SUB(CURDATE(), INTERVAL 30 DAY)
           THEN 'Active'
           ELSE 'Inactive'
       END AS customer_status
FROM orders
GROUP BY customer_id;

-- 3. Customer paling loyal (frekuensi order)
SELECT customer_id,
       COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;

-- 4. Customer dengan total belanja terbesar
SELECT customer_id,
       SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id
ORDER BY total_spent DESC;

-- 5. Rata-rata belanja per customer
SELECT customer_id,
       AVG(total_amount) AS avg_spending
FROM orders
GROUP BY customer_id;
```

4. Insights

Berdasarkan hasil analisis, diperoleh beberapa insight penting:

* Terdapat sejumlah pelanggan yang sudah lama tidak melakukan transaksi (inactive customers)
* Sebagian kecil pelanggan memiliki frekuensi pembelian yang tinggi (loyal customers)
* Pelanggan loyal memberikan kontribusi besar terhadap total pendapatan
* Rata-rata nilai transaksi berbeda antar pelanggan, menunjukkan adanya segmentasi nilai pelanggan

Insight ini menunjukkan bahwa perusahaan perlu fokus tidak hanya pada akuisisi pelanggan baru, tetapi juga mempertahankan pelanggan lama.

5. Business Recommendations

Berdasarkan insight di atas, berikut rekomendasi bisnis:

1. **Customer Retention Campaign**
   Jalankan promosi khusus untuk mengaktifkan kembali pelanggan yang sudah tidak aktif

2. **Loyalty Program**
   Berikan reward atau benefit khusus untuk pelanggan dengan frekuensi pembelian tinggi

3. **Customer Segmentation**
   Kelompokkan pelanggan berdasarkan nilai transaksi untuk strategi marketing yang lebih tepat sasaran

4. **Personalized Marketing**
   Gunakan data histori pembelian untuk memberikan rekomendasi produk yang relevan

---

📌 **Tools**: SQL (MySQL / PostgreSQL)
📌 **Skill Highlighted**: Data Analysis, Customer Analysis, Aggregation, Business Insight
📌 **Level**: Beginner – Intermediate
