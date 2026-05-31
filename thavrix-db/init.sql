-- Products table
CREATE TABLE products (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  category TEXT NOT NULL,
  price NUMERIC(10,2) NOT NULL,
  image TEXT
);

-- Users table
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL
);

-- Transactions table
CREATE TABLE transactions (
  id SERIAL PRIMARY KEY,
  user_id INT REFERENCES users(id),
  product_id INT REFERENCES products(id),
  quantity INT NOT NULL,
  total NUMERIC(10,2) NOT NULL,
  status TEXT DEFAULT 'success',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample products (laptops, phones, Apple, Mac)
INSERT INTO products (name, category, price, image) VALUES
('Dell Inspiron Laptop', 'Laptop', 55000, 'https://via.placeholder.com/200x150?text=Dell+Inspiron'),
('HP Pavilion Laptop', 'Laptop', 60000, 'https://via.placeholder.com/200x150?text=HP+Pavilion'),
('MacBook Air M2', 'Laptop', 120000, 'https://via.placeholder.com/200x150?text=MacBook+Air+M2'),
('MacBook Pro 16"', 'Laptop', 180000, 'https://via.placeholder.com/200x150?text=MacBook+Pro+16'),
('iPhone 14', 'Phone', 80000, 'https://via.placeholder.com/200x150?text=iPhone+14'),
('iPhone 15 Pro', 'Phone', 120000, 'https://via.placeholder.com/200x150?text=iPhone+15+Pro'),
('Samsung Galaxy S23', 'Phone', 75000, 'https://via.placeholder.com/200x150?text=Galaxy+S23'),
('Samsung Galaxy Z Fold5', 'Phone', 150000, 'https://via.placeholder.com/200x150?text=Galaxy+Z+Fold5'),
('Google Pixel 8', 'Phone', 70000, 'https://via.placeholder.com/200x150?text=Pixel+8'),
('OnePlus 12', 'Phone', 65000, 'https://via.placeholder.com/200x150?text=OnePlus+12');
