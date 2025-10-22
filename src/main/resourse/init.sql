-- Tạo database
CREATE DATABASE IF NOT EXISTS jsp_servlet CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jsp_servlet;

-- Bảng ngôn ngữ
CREATE TABLE Language (
    LanguageID VARCHAR(10) PRIMARY KEY,
    Language VARCHAR(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng loại sản phẩm
CREATE TABLE ProductCategory (
    ProductCategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CanBeShipped BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng dịch tên loại sản phẩm
CREATE TABLE ProductCategoryTranslation (
    ProductCategoryID INT NOT NULL,
    LanguageID VARCHAR(10) NOT NULL,
    CategoryName VARCHAR(255) NOT NULL,
    PRIMARY KEY (ProductCategoryID, LanguageID),
    FOREIGN KEY (ProductCategoryID) REFERENCES ProductCategory(ProductCategoryID) ON DELETE CASCADE,
    FOREIGN KEY (LanguageID) REFERENCES Language(LanguageID) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng sản phẩm
CREATE TABLE Product (
    ProductID INT AUTO_INCREMENT PRIMARY KEY,
    Price DECIMAL(13,2) NOT NULL,
    Weight DECIMAL(13,3),
    ProductCategoryID INT NOT NULL,
    FOREIGN KEY (ProductCategoryID) REFERENCES ProductCategory(ProductCategoryID) ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Bảng dịch sản phẩm
CREATE TABLE ProductTranslation (
    ProductID INT NOT NULL,
    LanguageID VARCHAR(10) NOT NULL,
    ProductName VARCHAR(255) NOT NULL,
    ProductDescription TEXT,
    PRIMARY KEY (ProductID, LanguageID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID) ON DELETE CASCADE,
    FOREIGN KEY (LanguageID) REFERENCES Language(LanguageID) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE INDEX idx_ProductName ON ProductTranslation(ProductName(120));
CREATE FULLTEXT INDEX idx_Product_FT ON ProductTranslation(ProductName, ProductDescription);

INSERT INTO Language (LanguageID, Language) VALUES ('vi', 'Tiếng Việt'), ('en', 'English');

INSERT INTO ProductCategory (CanBeShipped) VALUES (TRUE), (FALSE);

INSERT INTO ProductCategoryTranslation (ProductCategoryID, LanguageID, CategoryName) VALUES
(1, 'vi', 'Điện tử'),
(1, 'en', 'Electronics'),
(2, 'vi', 'Dịch vụ'),
(2, 'en', 'Services');

INSERT INTO Product (Price, Weight, ProductCategoryID) VALUES
(1999.99, 1.25, 1),
(49.90, 0.2, 1),
(100.00, NULL, 2);

INSERT INTO ProductTranslation (ProductID, LanguageID, ProductName, ProductDescription) VALUES
(1, 'vi', 'Điện thoại X', 'Điện thoại cao cấp'),
(1, 'en', 'Smartphone X', 'High-end smartphone'),
(2, 'vi', 'Tai nghe Bluetooth', 'Tai nghe không dây'),
(2, 'en', 'Bluetooth Headset', 'Wireless headset'),
(3, 'vi', 'Lắp đặt', 'Dịch vụ lắp đặt'),
(3, 'en', 'Installation', 'Installation service');

-- Thêm ngôn ngữ Tây Ban Nha
INSERT INTO Language (LanguageID, Language) VALUES ('es', 'Español');

-- Thêm bản dịch cho ProductCategory
INSERT INTO ProductCategoryTranslation (ProductCategoryID, LanguageID, CategoryName) VALUES
(1, 'es', 'Electrónica'),
(2, 'es', 'Servicios');

-- Thêm bản dịch cho Product
INSERT INTO ProductTranslation (ProductID, LanguageID, ProductName, ProductDescription) VALUES
(1, 'es', 'Smartphone X', 'Smartphone de alta gama'),
(2, 'es', 'Auriculares Bluetooth', 'Auriculares inalámbricos'),
(3, 'es', 'Instalación', 'Servicio de instalación');