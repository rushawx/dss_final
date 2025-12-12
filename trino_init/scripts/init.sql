CREATE SCHEMA IF NOT EXISTS dds;

CREATE TABLE IF NOT EXISTS dds.Customer_Hub (
    customer_id BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Nation_Hub (
    nation_id INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Region_Hub (
    region_id INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Supplier_Hub (
    supplier_id BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Part_Hub (
    part_id BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Order_Hub (
    order_id BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Cust_Nation_Link (
    customer_id BIGINT NOT NULL,
    nation_id INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Supp_Nation_Link (
    supplier_id BIGINT NOT NULL,
    nation_id INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Line_Order_Part_Link (
    line_item_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    part_id BIGINT NOT NULL
);

CREATE TABLE IF NOT EXISTS dds.Customer_Satellite (
    customer_id BIGINT NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    customer_name VARCHAR,
    address VARCHAR,
    phone_number VARCHAR
);

CREATE TABLE IF NOT EXISTS dds.Nation_Satellite (
    nation_id INTEGER NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    nation_name VARCHAR
);

CREATE TABLE IF NOT EXISTS dds.Region_Satellite (
    region_id INTEGER NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    region_name VARCHAR
);

CREATE TABLE IF NOT EXISTS dds.Supplier_Satellite (
    supplier_id BIGINT NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    supplier_name VARCHAR,
    address VARCHAR,
    phone_number VARCHAR
);

CREATE TABLE IF NOT EXISTS dds.Part_Satellite (
    part_id BIGINT NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    part_name VARCHAR,
    mfgr VARCHAR,
    brand VARCHAR,
    type VARCHAR,
    size DECIMAL,
    retail_price DECIMAL
);

CREATE TABLE IF NOT EXISTS dds.Orders_Satellite (
    order_id BIGINT NOT NULL,
    load_date TIMESTAMP WITH TIME ZONE,
    order_date DATE,
    total_amount DECIMAL
);
