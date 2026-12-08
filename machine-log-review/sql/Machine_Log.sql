/* =========================================================
   Machine Log & Downtime Review
   Kendall Coating Works (synthetic data)
   November 2026: 19 production days, 2 shifts, 6 machines
   Question: Which machines lose the most time, why, and
   what should the plant fix first?
   Tables: machine_log (228 rows), machines (6 machines)
   ========================================================= */

/* Query 1: Explore machine_log
   First look at the daily log: one row per machine, per shift.
   Table: machine_log. All columns, first 10 rows (LIMIT 10). */

   SELECT * FROM machine_log
   LIMIT 10;

/* Query 2: Explore machines
   The six machines. Machine_ID links them to machine_log.
   Table: machines. All columns and all rows. */

   SELECT * FROM machines;

/* Query 3: All downtime events
   Any shift where a machine was down for any amount of time.
   Table: machine_log. Filter Downtime_Hours > 0.
   Sort by Downtime_Hours, largest first (DESC). */
SELECT * FROM machine_log
WHERE Downtime_Hours > 0
ORDER BY Downtime_Hours DESC;

/* Query 4: Material shortage downtime
   Shifts where a machine sat idle waiting on raw material.
   Tables: machine_log JOIN machines
   ON machine_log.Machine_ID = machines.Machine_ID
   Columns: machine_log.Log_Date, machine_log.Shift,
   machines.Machine_Name, machine_log.Downtime_Hours
   Filter: machine_log.Downtime_Reason = 'Material Shortage'
   Sort by machine_log.Log_Date. */
   SELECT machine_log.Log_Date, machine_log.Shift, machines.Machine_Name, machine_log.Downtime_Hours
FROM machine_log
JOIN machines ON machine_log.Machine_ID = machines.Machine_ID
WHERE machine_log.Downtime_Reason = 'Material Shortage'
ORDER BY machine_log.Log_Date;

/* Query 5: Powder Coat Line 2 mechanical downtime
   Line 2 has the second-most downtime. Are its breakdowns
   happening on one shift?
   Tables: machine_log JOIN machines
   ON machine_log.Machine_ID = machines.Machine_ID
   Columns: machine_log.Log_Date, machine_log.Shift,
   machine_log.Downtime_Hours, machine_log.Operator
   Filter: machines.Machine_Name = 'Powder Coat Line 2'
   AND machine_log.Downtime_Reason = 'Mechanical'
   Sort by machine_log.Log_Date. */
   
   SELECT machine_log.Log_Date, machine_log.Shift,
   machine_log.Downtime_Hours, machine_log.Operator
   FROM machine_log JOIN machines
   ON machine_log.Machine_ID = machines.Machine_ID
   WHERE machines.Machine_Name = 'Powder Coat Line 2'
   AND machine_log.Downtime_Reason = 'Mechanical'
   ORDER BY machine_log.Log_Date;
   
   /* Query 6: Downtime events by reason
   How many downtime events did each reason cause?
   Table: machine_log. Only rows with Downtime_Hours > 0.
   Show Downtime_Reason and COUNT(*), grouped by
   Downtime_Reason. Sort by COUNT(*), largest first (DESC). */
   
   SELECT Downtime_Reason, COUNT(*)
FROM machine_log
WHERE Downtime_Hours > 0
GROUP BY Downtime_Reason
ORDER BY COUNT(*) DESC;


/* Query 7: Export for Excel
   All 228 log rows with the machine name and type added,
   so Excel can total hours by machine, reason and shift.
   Tables: machine_log JOIN machines
   ON machine_log.Machine_ID = machines.Machine_ID
   Columns: machine_log.Log_ID, machine_log.Log_Date,
   machines.Machine_Name, machines.Machine_Type,
   machine_log.Shift, machine_log.Operator,
   machine_log.Scheduled_Hours, machine_log.Run_Hours,
   machine_log.Downtime_Hours, machine_log.Downtime_Reason
   No filter (all rows). Sort by machine_log.Log_ID. */
   
   SELECT machine_log.Log_ID, machine_log.Log_Date,
   machines.Machine_Name, machines.Machine_Type,
   machine_log.Shift, machine_log.Operator,
   machine_log.Scheduled_Hours, machine_log.Run_Hours,
   machine_log.Downtime_Hours, machine_log.Downtime_Reason FROM machine_log
   JOIN machines ON machine_log.Machine_ID = machines.Machine_ID
   ORDER BY machine_log.Log_ID;
   