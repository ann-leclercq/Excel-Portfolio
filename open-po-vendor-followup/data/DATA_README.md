# Open PO & Vendor Follow-up: Data Guide

**Company:** Kendall Coating Works (made up). A small coatings plant in northern Illinois.
**Report Date:** 12/4/2026. "Past due" is measured against this date.
**All data is synthetic.** No real company, vendor or person is named.

## Files
- `po_log.csv`: one row per purchase order (140 rows, POs dated August to November 2026)
- `vendors.csv`: one row per vendor (8 rows)
- `Open_PO_Data.xlsx`: the same two tables on two sheets

## Table: po_log

| Column | What it is | Example |
|---|---|---|
| PO_Number | Purchase order number | PO-26136 |
| PO_Date | Date the PO was placed | 2026-10-02 |
| Vendor_ID | Links to the vendors table | V101 |
| Item_Description | What was ordered | Epoxy Resin, 55 gal drum |
| Qty_Ordered | Quantity on the PO | 2 |
| Qty_Received | Quantity received so far | 0 |
| Unit_Cost | Cost per unit ($) | 1196.89 |
| PO_Total | Qty_Ordered × Unit_Cost | 2393.78 |
| Open_Amount | Dollars not yet received: (Qty_Ordered − Qty_Received) × Unit_Cost | 2393.78 |
| Promise_Date | Date the vendor promised delivery | 2026-10-26 |
| Received_Date | Date the PO was fully received (blank if not yet) | (blank) |
| Status | Open, Partial or Received (see below) | Open |

**Status values**
- **Open:** nothing received yet
- **Partial:** some received, some still to come
- **Received:** everything received; Open_Amount is 0

## Table: vendors

| Column | What it is | Example |
|---|---|---|
| Vendor_ID | Vendor number (matches po_log) | V101 |
| Vendor_Name | Vendor name | Midwest Resin Supply |
| Category | What they supply | Raw Materials |
| Contact_Name | Who to call | Dale Kowalski |
| Phone | Contact phone (555 numbers) | 630-555-0141 |
| Payment_Terms | Payment terms | Net 30 |

Categories: Raw Materials, Packaging, Maintenance & Repair, Shop Supplies, Office Supplies, Safety.

## Definitions
- **Open PO:** Status is Open or Partial.
- **Past-due PO:** an open PO whose Promise_Date is before the Report Date (12/4/2026).
- **Join:** po_log.Vendor_ID = vendors.Vendor_ID

## Dates
Dates are stored as text in year-month-day order (2026-11-05), so they sort and compare correctly in SQL. Excel turns them into real dates when it opens the CSV.
