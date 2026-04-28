-- =====================================================
-- Smart Library API - Database Schema (Neon PostgreSQL)
-- =====================================================

-- Drop tables if exist (untuk setup ulang)
DROP TABLE IF EXISTS loans CASCADE;
DROP TABLE IF EXISTS books CASCADE;
DROP TABLE IF EXISTS members CASCADE;
DROP TABLE IF EXISTS authors CASCADE;
DROP TABLE IF EXISTS categories CASCADE;

-- =====================================================
-- 1. Tabel Categories
-- =====================================================
CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 2. Tabel Authors
-- =====================================================
CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    biography TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 3. Tabel Members
-- =====================================================
CREATE TABLE members (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    member_type VARCHAR(50) DEFAULT 'regular',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. Tabel Books
-- =====================================================
CREATE TABLE books (
    id SERIAL PRIMARY KEY,
    isbn VARCHAR(20) UNIQUE,
    title VARCHAR(200) NOT NULL,
    author_id INTEGER REFERENCES authors(id) ON DELETE SET NULL,
    category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    total_copies INTEGER DEFAULT 0,
    available_copies INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 5. Tabel Loans (Peminjaman)
-- =====================================================
CREATE TABLE loans (
    id SERIAL PRIMARY KEY,
    book_id INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    member_id INTEGER NOT NULL REFERENCES members(id) ON DELETE CASCADE,
    loan_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date TIMESTAMP NOT NULL,
    return_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'borrowed',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- Indexes untuk performa query
-- =====================================================
CREATE INDEX idx_loans_member_id ON loans(member_id);
CREATE INDEX idx_loans_book_id ON loans(book_id);
CREATE INDEX idx_loans_loan_date ON loans(loan_date);
CREATE INDEX idx_books_author_id ON books(author_id);
CREATE INDEX idx_books_category_id ON books(category_id);

-- =====================================================
-- Seed Data (Data Awal untuk Testing)
-- =====================================================

-- Categories
INSERT INTO categories (name) VALUES
('Fiksi'),
('Teknologi'),
('Sejarah'),
('Sains'),
('Bisnis');

-- Authors
INSERT INTO authors (name, biography) VALUES
('J.K. Rowling', 'Penulis seri Harry Potter'),
('Andrea Hirata', 'Penulis novel Laskar Pelangi'),
('Raditya Dika', 'Penulis dan komedian Indonesia'),
('Dee Lestari', 'Penulis novel Supernova'),
('Tere Liye', 'Penulis fiksi Indonesia');

-- Members
INSERT INTO members (full_name, email, member_type) VALUES
('Budi Santoso', 'budi@email.com', 'premium'),
('Ani Wijaya', 'ani@email.com', 'regular'),
('Citra Dewi', 'citra@email.com', 'premium'),
('Dedi Pratama', 'dedi@email.com', 'regular'),
('Eka Putri', 'eka@email.com', 'premium');

-- Books
INSERT INTO books (isbn, title, author_id, category_id, total_copies, available_copies) VALUES
('978-0-7475-3269-9', 'Harry Potter dan Batu Bertuah', 1, 1, 5, 3),
('978-979-3062-79-9', 'Laskar Pelangi', 2, 1, 3, 2),
('978-979-7945-23-5', 'Kambing Jantan', 3, 1, 4, 3),
('978-979-3604-01-4', 'Supernova: Ksatria, Puteri, dan Bintang Jatuh', 4, 1, 3, 2),
('978-602-030-290-8', 'Hafalan Shalat Delisa', 5, 1, 4, 3),
('978-0-13-110362-7', 'The C Programming Language', 1, 2, 2, 1),
('978-979-3062-80-5', 'Sang Pemimpi', 2, 1, 3, 2);

-- Loans (Peminjaman) - Data untuk Top Borrowers
INSERT INTO loans (book_id, member_id, loan_date, due_date, status) VALUES
-- Budi Santoso (member_id=1) - 5 peminjaman, favorit: Harry Potter
(1, 1, '2024-01-15 10:00:00', '2024-01-29 10:00:00', 'returned'),
(1, 1, '2024-02-10 14:30:00', '2024-02-24 14:30:00', 'returned'),
(1, 1, '2024-03-05 09:00:00', '2024-03-19 09:00:00', 'returned'),
(2, 1, '2024-04-12 11:00:00', '2024-04-26 11:00:00', 'returned'),
(3, 1, '2024-05-20 16:00:00', '2024-06-03 16:00:00', 'borrowed'),

-- Ani Wijaya (member_id=2) - 4 peminjaman, favorit: Laskar Pelangi
(2, 2, '2024-01-20 08:00:00', '2024-02-03 08:00:00', 'returned'),
(2, 2, '2024-03-15 13:00:00', '2024-03-29 13:00:00', 'returned'),
(4, 2, '2024-04-20 10:30:00', '2024-05-04 10:30:00', 'returned'),
(2, 2, '2024-06-01 15:00:00', '2024-06-15 15:00:00', 'borrowed'),

-- Citra Dewi (member_id=3) - 3 peminjaman, favorit: Supernova
(4, 3, '2024-02-05 11:00:00', '2024-02-19 11:00:00', 'returned'),
(4, 3, '2024-05-10 09:30:00', '2024-05-24 09:30:00', 'returned'),
(5, 3, '2024-06-15 14:00:00', '2024-06-29 14:00:00', 'borrowed'),

-- Dedi Pratama (member_id=4) - 2 peminjaman
(3, 4, '2024-03-20 10:00:00', '2024-04-03 10:00:00', 'returned'),
(6, 4, '2024-05-25 16:00:00', '2024-06-08 16:00:00', 'borrowed'),

-- Eka Putri (member_id=5) - 1 peminjaman
(5, 5, '2024-04-10 08:30:00', '2024-04-24 08:30:00', 'returned');

