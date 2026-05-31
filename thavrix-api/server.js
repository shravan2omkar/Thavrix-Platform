const express = require("express");
const bodyParser = require("body-parser");
const { Pool } = require("pg");
const client = require("prom-client"); // Prometheus monitoring

const app = express();
app.use(bodyParser.json());

// PostgreSQL connection (matches docker-compose)
const pool = new Pool({
  user: "postgres",
  host: "thavrix-db",        // Docker service name
  database: "thavrix",       // matches POSTGRES_DB
  password: "postgres",
  port: 5432,
});

// Prometheus metrics setup
const register = client.register;
const txCounter = new client.Counter({
  name: "transactions_total",
  help: "Total number of successful transactions"
});
const txFailedCounter = new client.Counter({
  name: "transactions_failed_total",
  help: "Total number of failed transactions"
});
const httpRequestDuration = new client.Histogram({
  name: "http_request_duration_seconds",
  help: "Duration of HTTP requests in seconds",
  labelNames: ["method", "route", "status_code"]
});

// Middleware to measure request duration
app.use((req, res, next) => {
  const end = httpRequestDuration.startTimer();
  res.on("finish", () => {
    end({ method: req.method, route: req.path, status_code: res.statusCode });
  });
  next();
});

// Get all products
app.get("/api/products", async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM products ORDER BY id ASC");
    res.json(result.rows);
  } catch (err) {
    console.error("Error fetching products:", err.message);
    txFailedCounter.inc();
    res.status(500).json({ error: "Failed to fetch products" });
  }
});

// Buy product (create transaction)
app.post("/api/buy", async (req, res) => {
  try {
    const { userId, productId, quantity } = req.body;
    const product = await pool.query("SELECT price FROM products WHERE id=$1", [productId]);

    if (product.rows.length === 0) {
      txFailedCounter.inc();
      return res.status(404).json({ error: "Product not found" });
    }

    const total = product.rows[0].price * quantity;

    const tx = await pool.query(
      "INSERT INTO transactions (user_id, product_id, quantity, total, status) VALUES ($1,$2,$3,$4,'success') RETURNING *",
      [userId, productId, quantity, total]
    );

    txCounter.inc(); // increment Prometheus counter
    res.json(tx.rows[0]);
  } catch (err) {
    console.error("Transaction failed:", err.message);
    txFailedCounter.inc();
    res.status(500).json({ error: "Transaction failed" });
  }
});

// Prometheus metrics endpoint
app.get("/metrics", async (req, res) => {
  res.setHeader("Content-Type", register.contentType);
  res.end(await register.metrics());
});

// Health check endpoint
app.get("/health", (req, res) => {
  res.json({ status: "ok", timestamp: new Date().toISOString() });
});

// Start server
const PORT = 4000;
app.listen(PORT, () => console.log(`✅ Thavrix API running on port ${PORT}`));
