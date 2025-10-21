CREATE DATABASE MetaDB;
GO
USE MetaDB;
GO

CREATE TABLE ETL_Metadata (
    TableName      VARCHAR(50) PRIMARY KEY,   -- GIAOVIEN, BOMON, ...
    LSET           DATETIME NULL,             -- Last Successful Extract Time
    CET            DATETIME NULL,             -- Current Extract Time
    UpdatedAt      DATETIME DEFAULT GETDATE()
);

-- Ví dụ khởi tạo metadata
INSERT INTO ETL_Metadata (TableName, LSET, CET)
VALUES ('GIAOVIEN', NULL, NULL),
       ('BOMON', NULL, NULL);


SELECT * FROM ETL_Metadata