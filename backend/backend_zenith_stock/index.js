const express = require('express');
const cors = require('cors');
const db = require('./config/db');

const app = express();
const PORT = 3000;

// Middleware
app.use(cors());
app.use(express.json());

// 1. API GET Customers
app.get('/api/customers', (req, res) => {
    const sql = 'SELECT * FROM customers';
    
    db.query(sql, (err, results) => {
        if (err) {
            return res.status(500).json({ status: 'error', message: err.message });
        }
        res.status(200).json({
            status: 'success',
            data: results 
        });
    });
});

// 2. API GET Items (Barang)
app.get('/api/items', (req, res) => {
    const sql = 'SELECT * FROM items';
    
    db.query(sql, (err, results) => {
        if (err) {
            return res.status(500).json({ status: 'error', message: err.message });
        }
        res.status(200).json({
            status: 'success',
            data: results // Format 'data' yang diekstrak oleh Flutter
        });
    });
});

// 3. API GET Sales (Penjualan)

app.get('/api/sales', (req, res) => {
    const sql = 'SELECT * FROM sales';
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        res.status(200).json({ status: 'success', data: results });
    });
});

//4. API GET Sales Details (Detail Penjualan)
app.get('/api/stock-in', (req, res) => {
    const sql = `
        SELECT s.id, s.tanggal, s.qty, i.kode_barang, i.nama_barang 
        FROM stock_in s 
        JOIN items i ON s.item_id = i.id
    `;
    
    db.query(sql, (err, results) => {
        if (err) {
            console.error("Error pada GET /api/stock-in:", err.message); 
            
            return res.status(500).json({ status: 'error', message: err.message });
        }
        res.status(200).json({ status: 'success', data: results });
    });
});

// API POST: Tambah Stok Masuk & Update Otomatis ke Master Barang
app.post('/api/stock-in', (req, res) => {
    const { tanggal, item_id, qty } = req.body;

    if (!tanggal || !item_id || !qty || qty <= 0) {
        return res.status(400).json({ status: 'error', message: 'Data tidak valid atau tidak lengkap' });
    }

    db.beginTransaction((err) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });

        const sqlInsertStock = 'INSERT INTO stock_in (tanggal, item_id, qty) VALUES (?, ?, ?)';
        db.query(sqlInsertStock, [tanggal, item_id, qty], (err, result) => {
            if (err) {
                return db.rollback(() => {
                    res.status(500).json({ status: 'error', message: 'Gagal mencatat riwayat stok masuk' });
                });
            }
            const sqlUpdateMaster = 'UPDATE items SET stok = stok + ? WHERE id = ?';
            db.query(sqlUpdateMaster, [qty, item_id], (err, result) => {
                if (err) {
                    return db.rollback(() => {
                        res.status(500).json({ status: 'error', message: 'Gagal memperbarui master data barang' });
                    });
                }
                db.commit((err) => {
                    if (err) {
                        return db.rollback(() => {
                            res.status(500).json({ status: 'error', message: err.message });
                        });
                    }
                    
                    res.status(201).json({
                        status: 'success',
                        message: 'Stok masuk berhasil dicatat dan master data diperbarui!'
                    });
                });
            });
        });
    });
});

// API POST: Transaksi Penjualan, Validasi Stok, & Pengurangan stok
app.post('/api/sales-transactions', (req, res) => {
    const { tanggal, customer_id, sales_id, item_id, qty } = req.body;

    if (!tanggal || !customer_id || !sales_id || !item_id || !qty || qty <= 0) {
        return res.status(400).json({ status: 'error', message: 'Data transaksi tidak lengkap' });
    }

    db.beginTransaction((err) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        const sqlCheckStock = 'SELECT stok, nama_barang FROM items WHERE id = ?';
        db.query(sqlCheckStock, [item_id], (err, results) => {
            if (err || results.length === 0) {
                return db.rollback(() => {
                    res.status(500).json({ status: 'error', message: 'Barang tidak ditemukan' });
                });
            }

            const currentStock = results[0].stok;
            const itemName = results[0].nama_barang;
            if (currentStock < qty) {
                return db.rollback(() => {
                    res.status(400).json({ 
                        status: 'error', 
                        message: `Stok untuk ${itemName} tidak mencukupi. Stok saat ini: ${currentStock}` 
                    });
                });
            }
            const sqlInsertTrx = 'INSERT INTO sales_transactions (tanggal, customer_id, sales_id, item_id, qty) VALUES (?, ?, ?, ?, ?)';
            db.query(sqlInsertTrx, [tanggal, customer_id, sales_id, item_id, qty], (err, result) => {
                if (err) {
                    return db.rollback(() => {
                        res.status(500).json({ status: 'error', message: 'Gagal mencatat transaksi penjualan' });
                    });
                }
                const sqlReduceStock = 'UPDATE items SET stok = stok - ? WHERE id = ?';
                db.query(sqlReduceStock, [qty, item_id], (err, result) => {
                    if (err) {
                        return db.rollback(() => {
                            res.status(500).json({ status: 'error', message: 'Gagal memperbarui sisa stok master' });
                        });
                    }
                    db.commit((err) => {
                        if (err) {
                            return db.rollback(() => {
                                res.status(500).json({ status: 'error', message: err.message });
                            });
                        }
                        
                        res.status(201).json({
                            status: 'success',
                            message: 'Transaksi penjualan berhasil dan stok telah dikurangi!'
                        });
                    });
                });
            });
        });
    });
});

// 6. API GET Top Sales (Berdasarkan total Qty Penjualan terbanyak)
app.get('/api/analytics/top-sales', (req, res) => {
    const sql = `
        SELECT s.nama_sales, SUM(t.qty) as total_terjual 
        FROM sales_transactions t 
        JOIN sales s ON t.sales_id = s.id 
        GROUP BY t.sales_id 
        ORDER BY total_terjual DESC 
        LIMIT 1
    `;
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        res.status(200).json({ status: 'success', data: results[0] || { nama_sales: '-', total_terjual: 0 } });
    });
});

// 7. API GET Top Items (Berdasarkan total Qty Penjualan terbanyak)
app.get('/api/analytics/top-item', (req, res) => {
    const sql = `
        SELECT i.nama_barang, SUM(t.qty) as total_terjual 
        FROM sales_transactions t 
        JOIN items i ON t.item_id = i.id 
        GROUP BY t.item_id 
        ORDER BY total_terjual DESC 
        LIMIT 1
    `;
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        res.status(200).json({ status: 'success', data: results[0] || { nama_barang: '-', total_terjual: 0 } });
    });
});

// 8. API GET Top Customer (Berdasarkan total Qty Pembelian terbanyak)
app.get('/api/analytics/top-customer', (req, res) => {
    const sql = `
        SELECT c.nama_customer, SUM(t.qty) as total_beli 
        FROM sales_transactions t 
        JOIN customers c ON t.customer_id = c.id 
        GROUP BY t.customer_id 
        ORDER BY total_beli DESC 
        LIMIT 1
    `;
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        res.status(200).json({ status: 'success', data: results[0] || { nama_customer: '-', total_beli: 0 } });
    });
});

// API GET Sales Transactions (Riwayat Penjualan)
app.get('/api/sales-transactions', (req, res) => {
    const sql = `
        SELECT t.id, t.tanggal, t.qty, 
               c.nama_customer, s.nama_sales, i.nama_barang 
        FROM sales_transactions t
        JOIN customers c ON t.customer_id = c.id
        JOIN sales s ON t.sales_id = s.id
        JOIN items i ON t.item_id = i.id
    `;
    db.query(sql, (err, results) => {
        if (err) return res.status(500).json({ status: 'error', message: err.message });
        res.status(200).json({ status: 'success', data: results });
    });
});

// Jalankan Server
app.listen(PORT, () => {
    console.log(`Server API berjalan di http://localhost:${PORT}`);
});