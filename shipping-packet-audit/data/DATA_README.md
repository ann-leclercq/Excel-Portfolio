# Shipping Packet Audit: Data Guide

**Company:** Kendall Coating Works (made up). The same small coatings plant as the Open PO project.
**Audit period:** shipments from October 1 to November 30, 2026. **Report Date:** 12/4/2026.
**All data is synthetic.** No real company, customer or person is named.

## Files
- `shipments.csv`: the shipping log, one row per shipment (150 rows)
- `sales_orders.csv`: one row per sales order, with its invoice details (150 rows)
- `Shipping_Audit_Data.xlsx`: the same two tables on two sheets

Each sales order shipped once, so every shipment matches exactly one sales order.

## What's in a shipping packet
Every outgoing shipment should leave with three documents:
- **Packing slip:** what's in the box, for the customer to check against
- **Signed BOL (bill of lading):** the carrier's or customer's signature that they took the freight. Without it, it's hard to prove the order shipped.
- **COA (certificate of analysis):** the lab sheet showing the batch meets spec. Coatings customers often need it to accept the material.

After the shipment goes out, accounting invoices the customer for the quantity that shipped.

## Table: shipments

| Column | What it is | Example |
|---|---|---|
| Ship_ID | Shipment number | SH-7301 |
| SO_Number | Sales order it shipped against (links to sales_orders) | SO-48102 |
| Ship_Date | Date it left the dock | 2026-10-05 |
| Carrier | Prairie Express LTL, Lakeshore Freight, or Customer Pickup | Customer Pickup |
| Qty_Shipped | Quantity that actually shipped | 4 |
| Packing_Slip | Packing slip in the packet? Yes / No | Yes |
| Signed_BOL | Signed bill of lading in the packet? Yes / No | Yes |
| COA | Certificate of analysis in the packet? Yes / No | Yes |

## Table: sales_orders

| Column | What it is | Example |
|---|---|---|
| SO_Number | Sales order number | SO-48102 |
| Customer_Name | Customer | Fox River Trailer Co. |
| Order_Date | Date the order was entered | 2026-10-01 |
| Product | What was ordered | Rust Inhibitor, 55 gal drum |
| Qty_Ordered | Quantity on the order | 4 |
| Unit_Price | Price per unit ($) | 1728.11 |
| Invoice_Status | Invoiced or Not Invoiced | Invoiced |
| Invoice_Number | Invoice number (blank if not invoiced) | INV-63002 |
| Invoice_Date | Date invoiced (blank if not invoiced) | 2026-10-07 |
| Invoice_Qty | Quantity billed on the invoice (0 if not invoiced) | 4 |

## The four audit checks
1. **Missing paperwork:** Packing_Slip, Signed_BOL or COA is "No".
2. **Shipped, not invoiced:** Invoice_Status is "Not Invoiced". The goods left, but the customer hasn't been billed.
3. **Under-billed:** invoiced, but Invoice_Qty is less than Qty_Shipped. We shipped more than we charged for.
4. **Over-billed:** Invoice_Qty is more than Qty_Shipped. The customer was charged for product they didn't get.

## Join
shipments.SO_Number = sales_orders.SO_Number

## Dates
Dates are stored as text in year-month-day order (2026-11-05), so they sort and compare correctly in SQL. Excel turns them into real dates when it opens the CSV.
