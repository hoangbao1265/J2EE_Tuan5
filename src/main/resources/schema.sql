-- ============================================
-- Tạo database
-- ============================================
CREATE DATABASE IF NOT EXISTS productdb
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE productdb;

-- ============================================
-- Bảng category
-- ============================================
CREATE TABLE IF NOT EXISTS category (
    id   INT         NOT NULL AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Bảng product
-- ============================================
CREATE TABLE IF NOT EXISTS product (
    id          INT          NOT NULL AUTO_INCREMENT,
    name        VARCHAR(200) NOT NULL,
    image       VARCHAR(200),
    price       BIGINT       NOT NULL,
    category_id INT,
    PRIMARY KEY (id),
    CONSTRAINT fk_product_category
        FOREIGN KEY (category_id) REFERENCES category(id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- Dữ liệu mẫu - Category
-- ============================================
INSERT INTO category (name) VALUES
    ('Điện thoại'),
    ('Laptop'),
    ('Phụ kiện'),
    ('Máy tính bảng');

-- ============================================
-- Dữ liệu mẫu - Product
-- ============================================
INSERT INTO product (name, image, price, category_id) VALUES
    ('iPhone 15 Pro Max', 'iphone15promax.jpg',  34990000, 1),
    ('Samsung Galaxy S24', 'samsungs24.jpg',      22990000, 1),
    ('MacBook Air M2',    'macbookairm2.jpg',     28990000, 2),
    ('Dell XPS 15',       'dellxps15.jpg',        35000000, 2),
    ('AirPods Pro',       'airpodspro.jpg',        6490000, 3),
    ('iPad Air 5',        'ipadair5.jpg',          17990000, 4);
