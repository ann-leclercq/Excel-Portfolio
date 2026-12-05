# Open PO & Vendor Follow-up: Kendall Coating Works

**Which purchase orders are late, how many dollars are still open, and which vendors should we call first?**

![Findings page](images/findings.png)

## The problem

A manufacturing plant can't run without its raw materials and supplies. When a vendor misses a promise date, production gets held up and customer orders ship late. Someone in the office has to keep the open purchase orders tracked, spot the late ones early, and get the vendors on the phone.

As a production scheduler, I was on the receiving end of this: a late component meant a job couldn't start. This project looks at it from the purchasing side.

The data covers 140 purchase orders from 8 vendors (August through November 2026) at a small coatings plant. The report finds every open PO, separates out the past-due ones, and turns them into a call list.

## What I found

- **27 POs are still open, worth $53,204.** 13 of them are past due, worth **$23,550**.
- **Midwest Resin Supply holds $16,161 of the past-due dollars (69%)** across 7 POs. Its oldest late PO, PO-26136, was promised 10/26/2026.
- **Past-due POs fall under 5 vendors.** The other 4 each owe less than $3,000.
- **Raw materials (resin and binder) make up most of the late dollars.** Production can't run without them.

## Recommendations

1. **Call Midwest Resin first.** Ask for new ship dates on all 7 late POs, starting with PO-26136.
2. **Line up a backup.** If Midwest can't commit to a date for the resin, check whether another approved vendor can cover the most urgent drums.
3. **Work the rest of the call list this week.** That's 4 more vendors, holding $7,389 in late orders.
4. **Update the promise dates in the PO log** after each call, so next week's report is accurate.

## Tools and approach

**SQL (DB Browser for SQLite):** [`sql/po_log.sql`](sql/po_log.sql)
- Found all open POs (Open or Partial) using **IN**, then filtered them by promise date to get the past-due ones.
- Joined the PO log to the vendor list on Vendor_ID, to bring in each vendor's name, contact and phone.
- Used **DISTINCT** to turn the 13 late POs into a call list with each vendor listed once.
- Exported all 140 POs, with vendor name and category, to CSV as the source for Excel.

**Excel:** [`excel/Open_PO_Dashboard.xlsx`](excel/Open_PO_Dashboard.xlsx)
- **Data:** the SQL export as an Excel Table, plus a **Past Due** column built with a nested IF. It checks whether money is still open, then whether the promise date falls before the report date.
- **Findings:** KPI tiles linked to the pivots, a bar chart of past-due dollars by vendor with an action title, and a vendor slicer connected to every pivot.
- **Recommendations:** the findings and next steps, written for a manager.
- **Dashboard:** the pivots behind the chart and KPI tiles.

Every number matches between SQL and Excel: 27 open POs, 13 past due and 5 vendors to call.

## Data

Synthetic. Kendall Coating Works, its vendors, contacts and dollars are all invented. Report Date: 12/4/2026. Column definitions are in [`data/DATA_README.md`](data/DATA_README.md).

## Files

| Folder | What's in it |
|---|---|
| `sql/` | All 7 queries, with comments |
| `excel/` | Workbook: Findings, Recommendations, Dashboard, Data |
| `data/` | po_log.csv, vendors.csv, DATA_README.md |
| `images/` | Findings page screenshot |
