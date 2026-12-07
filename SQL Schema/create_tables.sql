-- ============================================================
-- MBI807B Assessment 1 - Star Schema CREATE TABLE Scripts
-- Database  : retail_bi_dw
-- Generated : Step 9 ETL Pipeline
-- Author    : Patricia Mae Robles - Student ID 270876272
-- Strategy  : Incremental load (CREATE IF NOT EXISTS + append)
-- Cadence   : Aligned with Stats NZ quarterly RTS release
-- ============================================================

USE retail_bi_dw;

-- DIMENSION TABLES

CREATE TABLE IF NOT EXISTS dim_date (
    date_key             INT            NOT NULL,
    year                 INT            NOT NULL,
    quarter              INT            NOT NULL,
    quarter_label        VARCHAR(2)     NOT NULL,
    quarter_start_month  INT            NOT NULL,
    year_quarter_label   VARCHAR(10)    NOT NULL,
    PRIMARY KEY (date_key),
    UNIQUE (year, quarter)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS dim_category (
    category_key     INT            NOT NULL,
    store_category   VARCHAR(100)   NOT NULL,
    rts_category     VARCHAR(200)   NOT NULL,
    PRIMARY KEY (category_key),
    UNIQUE (store_category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS dim_location (
    location_key   INT           NOT NULL,
    location_type  VARCHAR(50)   NOT NULL,
    PRIMARY KEY (location_key),
    UNIQUE (location_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS dim_payment (
    payment_key     INT           NOT NULL,
    payment_method  VARCHAR(50)   NOT NULL,
    PRIMARY KEY (payment_key),
    UNIQUE (payment_method)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- FACT TABLES

CREATE TABLE IF NOT EXISTS fact_retail_transactions (
    transaction_id        VARCHAR(20)    NOT NULL,
    date_key              INT            NOT NULL,
    category_key          INT            NOT NULL,
    location_key          INT            NOT NULL,
    payment_key           INT            NOT NULL,
    customer_id           VARCHAR(20)    NOT NULL,
    item                  VARCHAR(100)   NOT NULL,
    price_per_unit        DECIMAL(10,2),
    quantity              INT,
    total_spent           DECIMAL(10,2),
    discount_applied      VARCHAR(20)    NOT NULL,
    transaction_date      DATE           NOT NULL,
    transaction_month     INT            NOT NULL,
    PRIMARY KEY (transaction_id),
    FOREIGN KEY (date_key)     REFERENCES dim_date(date_key),
    FOREIGN KEY (category_key) REFERENCES dim_category(category_key),
    FOREIGN KEY (location_key) REFERENCES dim_location(location_key),
    FOREIGN KEY (payment_key)  REFERENCES dim_payment(payment_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS fact_retail_benchmark (
    benchmark_id              INT             NOT NULL AUTO_INCREMENT,
    date_key                  INT             NOT NULL,
    category_key              INT             NOT NULL,
    rts_category              VARCHAR(200)    NOT NULL,
    store_total_spent         DECIMAL(15,2),
    store_transaction_count   INT,
    store_avg_price_per_unit  DECIMAL(10,2),
    store_avg_quantity        DECIMAL(10,2),
    rts_national_sales        DECIMAL(20,2),
    status                    VARCHAR(5),
    series_reference          VARCHAR(50),
    units                     VARCHAR(20),
    period                    DECIMAL(7,2),
    store_market_share_pct    DECIMAL(10,4),
    sales_gap                 DECIMAL(20,2),
    PRIMARY KEY (benchmark_id),
    UNIQUE KEY uq_date_category (date_key, category_key),
    FOREIGN KEY (date_key)     REFERENCES dim_date(date_key),
    FOREIGN KEY (category_key) REFERENCES dim_category(category_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
