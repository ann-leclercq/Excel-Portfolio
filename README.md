# Hi, I'm Ann

**Excel · VLOOKUP/XLOOKUP · UNIQUE · Pivot Tables · Slicers · Conditional Formatting · Dashboards · SQL · Tableau**

**Accounts Payable · Accounts Receivable · Purchasing · Operations · Junior Data Analytics**

I’ve spent 30+ years working my way up through office operations, and most of the last several were in manufacturing: as a production scheduler at one company and the front office coordinator at another. Along the way I’ve also managed an office, handled accounts receivable and collections, and supported a sales team. In every role, I've worked with the same daily reports everyone else gets. The difference was that I kept asking the reports questions. Which of these past-due dollars can we actually move? How many of these orders are right? Who is asking for all these samples?

Excel is where I found the answers, and I continue to grow my tool kit within it, as well as with SQL and Tableau. Most of these projects are real work I did for two manufacturers, rebuilt with synthetic data so they can be shared. A few are just for fun, like tracking October hurricane landfalls, because I can’t resist a good dataset.

I’m currently finishing a **Data Analytics certificate** at **Waubonsee Community College**. Whether you need someone to keep your AP/AR running cleanly or a junior analyst who already knows how the numbers get made, I’d love to talk.

**[Connect with me on LinkedIn](https://www.linkedin.com/in/ann-leclercq)**

## Projects

| Project | The question | Skills |
|---|---|---|
| **[Retail Deduction Review](lakeshore-deduction-review/)**<br>Lakeshore Chocolate Co. · confectionery (synthetic) | Grocery and wholesale customers took $524K off their payments in four months. How much was invalid, and which disputes have to be filed before the window closes? *(**$88,776 recoverable**, and $18,961 due in November.)* | SQL joins, IN, BETWEEN, CSV export, IFS, pivot tables, executive findings page |
| **[Ops Ticket Review](ops-ticket-review/)**<br>Prairie Gate IT Services (synthetic) | What's driving ticket volume and missed SLAs, and what should the service team fix first? *(One client logged **18 network tickets in October vs. 1** in the two months before.)* | SQL joins, date filters, pivot tables, slicers, conditional formatting, executive findings page |
| **[Pricing Escalations Review](quote-pricing-escalations/)**<br>Ridgeline Power Transformers (self-directed) | Inside Sales logged 262 pricing escalations in 11 weeks. What's causing them, and what do they cost? *(Stale costs: **1 in 3 escalations, $751K**.)* | SQL (SQLite), SUMIF/COUNTIF, pivot tables, slicers, executive findings page |
| **[AR Aging & Collections Analysis](ar-aging-collections/)**<br>Fox River Supply Co. (self-directed) | At month-end, how much of $490K in open AR is past due, who should get the first collection calls, and which invoices can't be collected until billing fixes them? *(Two customers hold **88% of the 61+ day dollars**.)* | Pivot tables, slicers, SQL (SQLite), Tableau Public |
| **[Past-Due Order Analysis](manufacturer-one-past-due/)**<br>Manufacturer One · aerospace components | Leadership said "make more work orders" to clear **$10M+ in past-due orders**. How much of that could Planning actually move? *(About 15%. The rest belonged to Operations.)* | XLOOKUP, SUMIFS, conditional formatting, aging buckets, dashboard with tie-out checks |
| **[Sales Order / PO Audit](manufacturer-two-so-po-audit/)**<br>Manufacturer Two · caps and closures | Out of 65–85 sales orders a day, how many were entered correctly, and what went wrong with the rest? *(It caught a **57,000-unit order that should have been 5,700**.)* | COUNTA(UNIQUE), data validation dropdowns, pivot tables, color-coded pie chart |
| **[Sample Tracker Dashboard](manufacturer-two-sample-tracker/)**<br>Manufacturer Two · caps and closures | How many samples are we sending, who are the heaviest requesters, and are we paying for shipments that actually went out? | Excel tables, pivot tables with date grouping, slicers, line chart |
| **[Book Stock Review](book-stock-review/)**<br>Lakeshore Press · book publishing (synthetic) | Where is the inventory money sitting? *($262K in overstock, and cookbooks tie up **$26,736 per overstocked title**, 3× any other imprint.)* | SQL joins, pivot tables, slicers, stoplight conditional formatting |
| **[Open PO & Vendor Follow-up](open-po-vendor-followup/)**<br>Kendall Coating Works · coatings manufacturing (synthetic) | Which purchase orders are late, and which vendors do we call first? *(13 POs, **$23,550 past due**, 69% of it at one resin vendor.)* | SQL joins, IN, DISTINCT, nested IF, pivot tables, slicers, KPI tiles |
| **[Shipping Packet Audit](shipping-packet-audit/)**<br>Kendall Coating Works · coatings manufacturing (synthetic) | Do 150 shipping packets match their sales orders and invoices? *(35 failed, and **$30,966 shipped but was never billed**.)* | SQL joins, multi-condition filters, column-to-column comparisons, COUNTIF, nested IF, pivot tables, KPI tiles |
| **[Machine Log Review](machine-log-review/)**<br>Kendall Coating Works · coatings manufacturing (synthetic) | Which machines lose the most production time, and why? *(124 hours down in November, and **38% of it was waiting on resin**.)* | SQL joins, COUNT with GROUP BY, pivot tables, KPI tiles, calculated uptime % |

## About the data

Every project uses **synthetic data**. Customers, people, part numbers, order numbers and dollar amounts are all invented, and employers are called Manufacturer One and Manufacturer Two. The problems, the processes and the workbooks are how I really did the work.

## Opening the workbooks

Some workbooks use **XLOOKUP** and **UNIQUE**. These need Excel for Microsoft 365, Excel 2021 or later, or the free Excel for the web. Older versions of Excel still show the saved results, but can't recalculate them.
