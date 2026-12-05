/* =========================================================
   Open PO & Vendor Follow-up
   Kendall Coating Works (synthetic data)
   Report Date: 12/4/2026
   Question: Which purchase orders are late, how many dollars
   are still open, and which vendors should we call first?
   Tables: po_log (140 POs), vendors (8 vendors)
   ========================================================= */

/* Query 1: Explore po_log
   First look at the PO table: the columns, how dates are written,
   and what the Status values look like.
   Table: po_log. Show all columns, first 10 rows only. */
SELECT * FROM po_log
LIMIT 10;

/* Query 2: Explore vendors
   First look at the vendor table. Vendor_ID is the column
   that links it to po_log.
   Table: vendors. Show all columns and all rows. */
SELECT * FROM vendors;


/* Query 3: All open POs
   An open PO is anything not fully received: Status 'Open'
   (nothing in yet) or 'Partial' (some in, some still coming).
   Table: po_log. Filter Status IN ('Open', 'Partial').
   Sort by Promise_Date, oldest first, so the longest-waiting
   orders are at the top. */
SELECT * FROM po_log
WHERE Status IN ('Open','Partial')
ORDER BY Promise_Date Asc;

/* Query 4: Past-due open POs
   Same open POs, but only the ones the vendor promised before
   the report date. These are the orders we are waiting on.
   Table: po_log. Filter Status IN ('Open', 'Partial')
   AND Promise_Date < '2026-12-04'.
   Sort by Open_Amount, largest first, so the biggest
   dollars get called on first. */
  
SELECT * FROM po_log
WHERE Status IN ('Open','Partial')
AND Promise_Date < '2026-12-04'
ORDER BY Open_Amount DESC;

/* Query 5: Past-due POs with vendor contact info
   Query 4 shows the late POs, but only a Vendor_ID. To make the
   calls we need the vendor name, contact and phone, which live
   in the vendors table.
   Tables: po_log JOIN vendors ON po_log.Vendor_ID = vendors.Vendor_ID
   Columns: po_log.PO_Number, vendors.Vendor_Name,
   vendors.Contact_Name, vendors.Phone, po_log.Item_Description,
   po_log.Promise_Date, po_log.Status, po_log.Open_Amount
   Filter: same as Query 4.
   Sort by vendors.Vendor_Name, then po_log.Promise_Date,
   so each vendor's late POs are grouped together for the call. */
SELECT po_log.PO_Number, vendors.Vendor_Name, vendors.Contact_Name, vendors.Phone, po_log.Item_Description, po_log.Promise_Date, po_log.Status, po_log.Open_Amount
FROM po_log
JOIN vendors ON po_log.Vendor_ID = vendors.Vendor_ID
WHERE po_log.Status IN ('Open','Partial')
AND po_log.Promise_Date < '2026-12-04'
ORDER BY vendors.Vendor_Name, po_log.Promise_Date;

/* Query 6: Vendor call list
   Query 5 repeats a vendor once for every late PO it has.
   For the call list we only need each vendor once.
   DISTINCT removes the repeated rows.
   Tables: same join as Query 5.
   Columns: DISTINCT vendors.Vendor_Name, vendors.Contact_Name,
   vendors.Phone
   Filter: same as Query 4.
   Sort by vendors.Vendor_Name. */
SELECT DISTINCT vendors.Vendor_Name, vendors.Contact_Name, vendors.Phone
FROM po_log
JOIN vendors ON po_log.Vendor_ID = vendors.Vendor_ID
WHERE po_log.Status IN ('Open','Partial')
AND po_log.Promise_Date < '2026-12-04'
ORDER BY vendors.Vendor_Name;

/* Query 7: Export for Excel
   All 140 POs with the vendor name and category added,
   so the Excel dashboard can show dollars by vendor and category.
   Tables: same join as Query 5. No filter (all rows).
   Columns: po_log.PO_Number, po_log.PO_Date, vendors.Vendor_Name,
   vendors.Category, po_log.Item_Description, po_log.Qty_Ordered,
   po_log.Qty_Received, po_log.Unit_Cost, po_log.PO_Total,
   po_log.Open_Amount, po_log.Promise_Date, po_log.Received_Date,
   po_log.Status
   Sort by po_log.PO_Number. */
 SELECT po_log.PO_Number, po_log.PO_Date, vendors.Vendor_Name, vendors.Category, po_log.Item_Description, po_log.Qty_Ordered, po_log.Qty_Received, po_log.Unit_Cost, po_log.PO_Total, po_log.Open_Amount, po_log.Promise_Date, po_log.Received_Date, po_log.Status
FROM po_log
JOIN vendors ON po_log.Vendor_ID = vendors.Vendor_ID
ORDER BY po_log.PO_Number;