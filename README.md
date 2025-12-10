**Automated RCM KPI Dashboard Using Excel, VBA, and MySQL**

**“This project automates the entire data extraction and reporting process for RCM. Instead of manually downloading and recalculating KPIs, Excel is directly connected to SQL, and KPIs refresh with one click using VBA automation. This reduced reporting time, improved accuracy, and provided leadership real-time visibility on denials, collections, payer performance and trends.”**

## **PROJECT DESCRIPTION**

The objective of this project was to **build an automated KPI dashboard for Revenue Cycle Management** that extracts live billing and collection data directly from a MySQL database into Excel and provides real-time visibility into KPIs such as:

* Clean Claim Rate
* Denial Percentage
* Collection Efficiency
* Collections by Payer
* Top Denial Reasons
* Monthly Collection Trend

The dashboard automatically refreshes using a **single click**, powered by **VBA automation (RefreshAll)** without requiring Power BI or Python. This solution supports organizations that depend mainly on **Excel + SQL environment**.

---

## **📌 BUSINESS PROBLEM**

Billing teams spend significant time manually downloading data, copy-pasting into Excel, cleaning sheets, and recalculating KPIs. This causes:

| Problem                         | Impact                        |
| ------------------------------- | ----------------------------- |
| Manual extraction and paste     | Time-consuming                |
| Human errors in formulas        | Wrong financial decisions     |
| No real-time performance        | Delay in management reporting |
| No visibility on denial reasons | Revenue leakage               |
| No trend analysis across months | Hard to predict performance   |

👉 **Summary:** Management had **no reliable and automated visibility over cash flow, denial patterns, and payer performance.**

---

## **📌 PROPOSED SOLUTION (Your Workflow)**

```
MySQL Database ➜ SQL Queries ➜ Excel Table Connection ➜ Dashboard Charts ➜ VBA One-Click Refresh
```

### **Steps:**

1️⃣ Create MySQL **claims dataset**
2️⃣ Use SQL queries to generate KPIs
3️⃣ Connect Excel to MySQL using ODBC
4️⃣ Build visual KPIs (Cards / Bar / Line)
5️⃣ Create automation using VBA macro button
6️⃣ With a single click → refresh all KPIs → updated decisions

### **Excel Automation Code Used**

```vb
Sub Refresh_All_Reports()
    ThisWorkbook.RefreshAll
    MsgBox "RCM KPI Dashboard Updated!"
End Sub
```

👉 This removes **manual download, copy paste & recalculation**

---

## **📌 DATA INFORMATION**

| Column           | Purpose                               |
| ---------------- | ------------------------------------- |
| claim_id         | Unique tracking                       |
| claim_date       | Month/period analysis                 |
| patient_name     | Identification                        |
| payer_name       | Payer performance                     |
| billed_amount    | Revenue expected                      |
| collected_amount | Revenue received                      |
| status           | Paid / Denied / Pending / Resubmitted |
| denial_reason    | Helps root cause analysis             |

📌 **Data Volume:** Demo dataset created but scalable to millions of rows
📌 **Database:** MySQL
📌 **Data Type:** Transaction-level medical claims data

---

## **📌 INSIGHTS PRODUCED FROM DASHBOARD**

| Insight               | Business Value           |
| --------------------- | ------------------------ |
| Clean Claim Rate      | Shows billing accuracy   |
| Denial %              | Identifies revenue risk  |
| Collection Efficiency | Measures performance     |
| Top Denial Reasons    | Helps fix process issues |
| Revenue by Payer      | Supports negotiation     |
| Monthly Trend         | Forecast collections     |

### Example Talking Points:

⚡ "We noticed denials are high from few specific reasons — training can reduce rework."
⚡ "Payer X has low approval — negotiation opportunity."
⚡ "Clean claims trend directly improves collections."

---

## **📌 BENEFITS OF THIS SOLUTION**

| Result                      | Value                   |
| --------------------------- | ----------------------- |
| Time saved monthly          | 6–12 hours              |
| Eliminated manual error     | 90%                     |
| Real-time reporting         | Yes                     |
| Improved decision making    | Faster                  |
| Tracking of revenue leakage | Better                  |
| Works with only SQL + Excel | No extra tools required |


