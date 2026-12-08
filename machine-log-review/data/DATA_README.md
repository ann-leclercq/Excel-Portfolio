# Machine Log & Downtime Review: Data Guide

**Company:** Kendall Coating Works (made up). The same coatings plant as the Open PO and Shipping Audit projects.
**Period:** November 2026, weekdays only (closed Thanksgiving Thursday and Friday): 19 production days, 2 shifts a day.
**All data is synthetic.** No real company or person is named.

## Files
- `machine_log.csv`: one row per machine, per shift, per day (228 rows)
- `machines.csv`: one row per machine (6 rows)
- `Machine_Log_Data.xlsx`: the same two tables on two sheets

## How the log works
Each machine is scheduled for 8 hours per shift. The operator logs how many of those hours the machine actually ran, how many it was down, and why. Run_Hours + Downtime_Hours always equals Scheduled_Hours.

## Table: machine_log

| Column | What it is | Example |
|---|---|---|
| Log_ID | Log entry number | L-5001 |
| Log_Date | Production date | 2026-11-02 |
| Machine_ID | Links to the machines table | M01 |
| Shift | 1st or 2nd | 1st |
| Operator | Who ran it (blank if no operator showed) | Hollis |
| Scheduled_Hours | Hours the machine was scheduled to run | 8 |
| Run_Hours | Hours it actually ran | 8 |
| Downtime_Hours | Hours it was down | 0 |
| Downtime_Reason | Why it was down (see below) | No Downtime |

**Downtime_Reason values**
- **No Downtime:** ran the full shift
- **Mechanical:** breakdown or repair
- **Changeover:** switching colors or products
- **Material Shortage:** waiting on raw material (resin, pigment)
- **No Operator:** nobody available to run it
- **Planned Maintenance:** scheduled upkeep

## Table: machines

| Column | What it is | Example |
|---|---|---|
| Machine_ID | Machine number (matches machine_log) | M02 |
| Machine_Name | Machine name | Powder Coat Line 2 |
| Machine_Type | Powder Coat, Liquid Paint, Oven or Mixing | Powder Coat |
| Department | Finishing or Batching | Finishing |

## Definitions
- **Downtime event:** a log row with Downtime_Hours greater than 0.
- **Uptime %:** Run_Hours ÷ Scheduled_Hours.
- **Join:** machine_log.Machine_ID = machines.Machine_ID

## Dates
Dates are stored as text in year-month-day order (2026-11-02), so they sort and compare correctly in SQL.
