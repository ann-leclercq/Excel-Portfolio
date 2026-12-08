# Shipping Packet Audit: Kendall Coating Works

**Do the shipping packets match the sales orders and invoices? Which are missing paperwork, which were never billed, and which were billed for the wrong quantity?**

![Findings page](images/findings.png)

## The problem

Every shipment that leaves a plant should go out with a complete packet: a packing slip, a signed bill of lading (BOL) and, for coatings, a certificate of analysis (COA). After it ships, accounting bills the customer for what actually went out the door.

When those two sides don't line up, the business loses money quietly. Product ships and never gets invoiced. An invoice bills fewer units than shipped, or more. A pickup leaves without a signature, so there's no proof it was delivered. None of it shows up until a customer disputes a bill or the month-end numbers don't tie.

This project audits two months of outgoing shipments (October and November 2026) at a small coatings plant. It checks all 150 packets against their sales orders and invoices.

## What I found

- **35 of 150 packets (23%) failed the audit:** 18 for missing paperwork and 17 for billing problems.
- **$30,966 shipped but was never billed.** 8 shipments have no invoice at all ($25,577), and 5 were invoiced for fewer units than shipped ($5,389).
- **Aurora Metal Fabricators has 4 of the 8 uninvoiced shipments ($19,363).** Three shipped 11/25–11/27, Thanksgiving week.
- **2 uninvoiced shipments are from October** and have gone unbilled for over a month.
- **4 customers were billed for more than they received ($2,942),** which is a likely dispute or short-pay.
- **Customer pickups cause the paperwork gaps:** 9 of 28 pickups left without a signed BOL.
- **5 of the 6 missing COAs are Fox River Trailer Co. shipments.**

## Recommendations

1. **Invoice the 8 open shipments now,** starting with the two from October and Aurora's $19,363.
2. **Send corrected invoices for the 5 under-billed orders, and issue credit memos for the 4 over-billed ones** before those customers short-pay.
3. **Require a signed BOL before any customer pickup leaves the dock.** A sign-out sheet at the will-call door would close most of the paperwork gap.
4. **Add a COA check to Fox River Trailer Co. orders,** since they need one with every shipment.
5. **Check shipped against invoiced every week,** especially around holidays and month-end, so nothing sits unbilled.

## Tools and approach

**SQL (DB Browser for SQLite):** [`sql/shipping_audit.sql`](sql/shipping_audit.sql)
- Found packets missing paperwork by checking three document columns with OR.
- Joined the shipping log to the sales orders on SO_Number to find shipments that were never invoiced.
- Compared two columns (quantity shipped vs. quantity invoiced) to find under-billed and over-billed orders.
- Exported all 150 shipments with their order and invoice details for Excel.

**Excel:** [`excel/Shipping_Audit.xlsx`](excel/Shipping_Audit.xlsx)
- **Data:** the SQL export as an Excel Table, plus four audit columns: a paperwork check (COUNTIF of "No"), a billing check (nested IF), the dollar variance (units shipped minus units billed, times price) and one Audit_Result label per packet.
- **Findings:** KPI tiles linked to the pivots, a bar chart of problems by type with an action title, and a slicer.
- **Recommendations:** the findings and next steps, written for a manager.
- **Dashboard:** the pivots behind the chart and tiles.

Every count matches between SQL and Excel: 18 missing paperwork, 8 not invoiced, 5 under-billed and 4 over-billed.

## Data

Synthetic. Kendall Coating Works, its customers and dollars are all invented. Shipments 10/1–11/30/2026, Report Date 12/4/2026. Column definitions and the four audit checks are explained in [`data/DATA_README.md`](data/DATA_README.md).

This is part of a three-project set built around one company: [Open PO & Vendor Follow-up](../open-po-vendor-followup/), this audit, and a machine log review (coming soon).

## Files

| Folder | What's in it |
|---|---|
| `sql/` | All 7 queries, with comments |
| `excel/` | Workbook: Findings, Recommendations, Dashboard, Data |
| `data/` | shipments.csv, sales_orders.csv, DATA_README.md |
| `images/` | Findings page screenshot |
