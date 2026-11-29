const express = require("express");
const helmet = require("helmet");
const cors = require("cors");
const { Pool } = require("pg");

const app = express();

app.use(helmet());
app.use(cors());
app.use(express.json());

const pool = new Pool({
  host: process.env.DB_HOST || "localhost",
  port: Number(process.env.DB_PORT || 5432),
  user: process.env.DB_USER || "bloguser",
  password: process.env.DB_PASSWORD || "blogpassword",
  database: process.env.DB_NAME || "blogdb"
});

app.get("/health", (req, res) => {
  res.status(200).json({
    status: "healthy",
    application: "Azure Blogging API"
  });
});

app.get("/api/posts", async (req, res) => {
  try {
    const result = await pool.query(
      "SELECT id, title, content, created_at FROM posts ORDER BY id DESC"
    );

    res.json(result.rows);
  } catch (error) {
    console.error("Database error:", error.message);
    res.status(500).json({ error: "Unable to retrieve posts" });
  }
});

app.post("/api/posts", async (req, res) => {
  const { title, content } = req.body;

  if (!title || !content) {
    return res.status(400).json({
      error: "Title and content are required"
    });
  }

  try {
    const result = await pool.query(
      "INSERT INTO posts (title, content) VALUES ($1, $2) RETURNING *",
      [title, content]
    );

    res.status(201).json(result.rows[0]);
  } catch (error) {
    console.error("Database error:", error.message);
    res.status(500).json({ error: "Unable to create post" });
  }
});

module.exports = { app, pool };
