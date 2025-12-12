INSERT INTO dds.Customer_Hub 
SELECT DISTINCT custkey AS customer_id 
FROM tpch.tiny.customer;

INSERT INTO dds.Customer_Satellite (customer_id, customer_name, address, phone_number)
SELECT custkey, name, address, phone 
FROM tpch.tiny.customer;

INSERT INTO dds.Nation_Hub 
SELECT DISTINCT nationkey AS nation_id 
FROM tpch.tiny.nation;

INSERT INTO dds.Nation_Satellite (nation_id, nation_name)
SELECT nationkey, name 
FROM tpch.tiny.nation;

INSERT INTO dds.Region_Hub 
SELECT DISTINCT regionkey AS region_id 
FROM tpch.tiny.region;

INSERT INTO dds.Region_Satellite (region_id, region_name)
SELECT regionkey, name 
FROM tpch.tiny.region;

INSERT INTO dds.Supplier_Hub 
SELECT DISTINCT suppkey AS supplier_id 
FROM tpch.tiny.supplier;

INSERT INTO dds.Supplier_Satellite (supplier_id, supplier_name, address, phone_number)
SELECT suppkey, name, address, phone 
FROM tpch.tiny.supplier;

INSERT INTO dds.Part_Hub 
SELECT DISTINCT partkey AS part_id 
FROM tpch.tiny.part;

INSERT INTO dds.Part_Satellite (part_id, part_name, mfgr, brand, type, size, retail_price)
SELECT partkey, name, mfgr, brand, type, size, retailprice 
FROM tpch.tiny.part;

INSERT INTO dds.Order_Hub 
SELECT DISTINCT orderkey AS order_id 
FROM tpch.tiny.orders;

INSERT INTO dds.Orders_Satellite (order_id, order_date, total_amount)
SELECT 
    o.orderkey, 
    o.orderdate, 
    SUM(l.extendedprice * (1 - l.discount)) AS total_amount
FROM tpch.tiny.orders o
JOIN tpch.tiny.lineitem l ON o.orderkey = l.orderkey 
GROUP BY o.orderkey, o.orderdate;

INSERT INTO dds.Cust_Nation_Link (customer_id, nation_id)
SELECT custkey, nationkey FROM tpch.tiny.customer;

INSERT INTO dds.Supp_Nation_Link (supplier_id, nation_id)
SELECT suppkey, nationkey FROM tpch.tiny.supplier;

INSERT INTO dds.Line_Order_Part_Link (line_item_id, order_id, part_id)
SELECT l.linenumber, l.orderkey, l.partkey FROM tpch.tiny.lineitem l;
