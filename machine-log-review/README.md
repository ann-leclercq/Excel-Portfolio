# Machine Log Review: Kendall Coating Works

**Which machines lose the most production time, why, and what should the plant fix first?**

![Findings page](images/findings.png)

## The problem

Every hour a machine sits idle is an hour of product that doesn't get made, and a job that may ship late. Operators log downtime every shift, but the log only helps if someone adds it up and asks what it's telling them.

As a production scheduler, I worked from these logs: a machine down on 2nd shift meant reshuffling tomorrow's schedule. This project looks at one month of them.

The data covers November 2026 at a small coatings plant: 6 machines, 2 shifts a day, 19 production days, 228 log entries in all.

## What I found

- **Machines ran 93.2% of scheduled time.** 124 of 1,824 hours were lost to downtime.
- **Material shortage cost the most time: 47 hours (38%).** All of it was on the Batch Mixer and Paint Booth A, on six days in November, waiting on resin.
- **The Batch Mixer lost the most time of any machine:** 41 hours, at 86.5% uptime. 34 of those hours were spent waiting on resin.
- **Mechanical problems happened most often:** 19 events, 39.5 hours. Powder Coat Line 2 had 10 of them, and 8 were on 2nd shift.
- **Every No Operator event was on 2nd shift:** 5 events, 20 hours.

## Recommendations

1. **Fix the resin supply first.** Expedite the late resin POs and keep a small safety stock, so the mixer never sits idle waiting on material.
2. **Have maintenance inspect Powder Coat Line 2,** and check what's different on 2nd shift: setup, PM checks or training.
3. **Line up backup coverage for 2nd shift,** so machines don't sit idle without an operator.
4. **Keep logging a downtime reason every shift,** and review this report monthly.

## Tools and approach

**SQL (DB Browser for SQLite):** [`sql/Machine_Log.sql`](sql/Machine_Log.sql)
- Filtered the log for every shift with downtime, and for material shortages.
- Joined the log to the machine list on Machine_ID to bring in machine names, then filtered with two conditions to isolate Powder Coat Line 2's mechanical breakdowns by shift.
- Used **COUNT with GROUP BY** to count downtime events by reason.
- Exported all 228 log entries with machine names and types for Excel.

**Excel:** [`excel/Machine_Log.xlsx`](excel/Machine_Log.xlsx)
- **Data:** the SQL export as an Excel Table.
- **Findings:** KPI tiles linked to the pivots (including uptime, calculated as run hours ÷ scheduled hours), and a bar chart of hours down by reason with an action title.
- **Recommendations:** the findings and next steps, written for a manager.
- **Dashboard:** pivots of hours by machine and downtime by reason.

The SQL event counts match the Excel pivots: 50 downtime events, 19 of them mechanical.

## Data

Synthetic. Kendall Coating Works, its machines and operators are all invented. November 2026, weekdays only. Column definitions are in [`data/DATA_README.md`](data/DATA_README.md).

## One plant, three reports

This is part 3 of a set built around the same company. The resin shortage here is the same supplier problem found in part 1.

1. [Open PO & Vendor Follow-up](../open-po-vendor-followup/): which purchase orders are late, and which vendors to call first
2. [Shipping Packet Audit](../shipping-packet-audit/): which shipments are missing paperwork or were never billed
3. **Machine Log Review**: where production time is being lost

## Files

| Folder | What's in it |
|---|---|
| `sql/` | All 7 queries, with comments |
| `excel/` | Workbook: Findings, Recommendations, Dashboard, Data |
| `data/` | machine_log.csv, machines.csv, DATA_README.md |
| `images/` | Findings page screenshot |
