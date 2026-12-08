/* =========================================================
   Shipping Packet Audit
   Kendall Coating Works (synthetic data)
   Shipments 10/1/2026 to 11/30/2026, Report Date 12/4/2026
   Question: Do the shipping packets match the sales orders
   and invoices? Which are missing paperwork, which were never
   billed, and which were billed for the wrong quantity?
   Tables: shipments (150), sales_orders (150)
   ========================================================= */

/* Query 1: Explore shipments
   First look at the shipping log and the three paperwork
   columns (Packing_Slip, Signed_BOL, COA).
   Table: shipments. All columns, first 10 rows (LIMIT 10). */
   
   SELECT * FROM shipments
   LIMIT 10;


/* Query 2: Explore sales_orders
   First look at the orders and their invoice details.
   SO_Number links it to shipments.
   Table: sales_orders. All columns, first 10 rows (LIMIT 10). */

   
   SELECT * FROM sales_orders
   LIMIT 10;

/* Query 3: Packets missing paperwork
   Every packet needs a packing slip, a signed BOL and a COA.
   A "No" in any of the three means the packet is incomplete.
   Table: shipments. Filter Packing_Slip = 'No'
   OR Signed_BOL = 'No' OR COA = 'No'.
   Sort by Carrier, then Ship_Date, to see if one carrier
   stands out. */
   SELECT * FROM shipments
   WHERE Packing_Slip = 'No'
   OR Signed_BOL = 'No'
   OR COA = 'No'
  ORDER BY Carrier, Ship_Date;


/* Query 4: Shipped but not invoiced
   The product left the dock, but the customer was never billed.
   Tables: shipments JOIN sales_orders
   ON shipments.SO_Number = sales_orders.SO_Number
   Columns: shipments.Ship_ID, shipments.SO_Number,
   sales_orders.Customer_Name, shipments.Ship_Date,
   sales_orders.Product, shipments.Qty_Shipped,
   sales_orders.Unit_Price
   Filter: sales_orders.Invoice_Status = 'Not Invoiced'
   Sort by shipments.Ship_Date, oldest first. */
   
   SELECT shipments.Ship_ID, shipments.SO_Number,
   sales_orders.Customer_Name, shipments.Ship_Date,
   sales_orders.Product, shipments.Qty_Shipped,
   sales_orders.Unit_Price FROM sales_orders
   JOIN shipments
   ON shipments.SO_Number = sales_orders.SO_Number
   WHERE sales_orders.Invoice_Status = 'Not Invoiced'
   ORDER BY shipments.Ship_Date ASC;
   
   /* Query 5: Under-billed shipments
   Invoiced, but for fewer units than actually shipped.
   We gave away product we never charged for.
   Tables: same join as Query 4.
   Columns: shipments.SO_Number, sales_orders.Customer_Name,
   sales_orders.Product, shipments.Qty_Shipped,
   sales_orders.Invoice_Qty, sales_orders.Unit_Price
   Filter: sales_orders.Invoice_Status = 'Invoiced'
   AND shipments.Qty_Shipped > sales_orders.Invoice_Qty
   Sort by sales_orders.Customer_Name. */

   SELECT shipments.Ship_ID, shipments.SO_Number,
sales_orders.Customer_Name, shipments.Ship_Date,
sales_orders.Product, shipments.Qty_Shipped,
sales_orders.Invoice_Qty, sales_orders.Unit_Price FROM shipments
   JOIN sales_orders
   ON shipments.SO_Number = sales_orders.SO_Number
   WHERE sales_orders.Invoice_Status = 'Invoiced'
   AND shipments.Qty_Shipped > sales_orders.Invoice_Qty
   ORDER BY sales_orders.Customer_Name;
   
   
   
   
   

/* Query 6: Over-billed shipments
   Invoiced for more units than actually shipped.
   The customer was charged for product they never got.
   Tables, columns and sort: same as Query 5.
   Filter: shipments.Qty_Shipped < sales_orders.Invoice_Qty */

SELECT shipments.Ship_ID, shipments.SO_Number,
sales_orders.Customer_Name, shipments.Ship_Date,
sales_orders.Product, shipments.Qty_Shipped,
sales_orders.Invoice_Qty, sales_orders.Unit_Price FROM shipments
   JOIN sales_orders
   ON shipments.SO_Number = sales_orders.SO_Number
   WHERE shipments.Qty_Shipped < sales_orders.Invoice_Qty
   ORDER BY sales_orders.Customer_Name;
   
   /* Query 7: Export for Excel
   All 150 shipments with their order and invoice details,
   so Excel can check every packet and total the dollars.
   Tables: same join as Query 4. No filter (all rows).
   Sort by shipments.Ship_ID. */
   
   SELECT shipments.Ship_ID, shipments.SO_Number, shipments.Ship_Date,
shipments.Carrier, sales_orders.Customer_Name, sales_orders.Product,
shipments.Qty_Shipped, sales_orders.Invoice_Status, sales_orders.Invoice_Qty,
sales_orders.Unit_Price, shipments.Packing_Slip, shipments.Signed_BOL,
shipments.COA
FROM shipments
   JOIN sales_orders
   ON shipments.SO_Number = sales_orders.SO_Number
   ORDER BY shipments.Ship_ID;