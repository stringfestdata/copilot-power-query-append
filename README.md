# Append Excel tables with Power Query and a Copilot skill

East puts Sales in column C. West puts it in B. South puts it in A. Can I combine all three tables without moving a column? And what happens when North starts sending me sales too?

[Download the Excel workbooks and skill (ZIP)](https://github.com/stringfestdata/copilot-power-query-append/archive/refs/heads/main.zip) and extract the folder. The sales data is fictional.

| To try this | Open this file |
| --- | --- |
| Refresh the report and add a region without Copilot | [Refresh.xlsx](Refresh.xlsx) |
| Build a query from three Excel tables with Copilot | [Start.xlsx](Start.xlsx) |
| See what the skill asks Copilot to do | [append-data-pq/SKILL.md](append-data-pq/SKILL.md) |

## Refresh the report

Open **Refresh.xlsx** in desktop Excel. **WeeklySales** contains a Power Query that appends the tables named East, West and South. The North table is already in the workbook for the next step.

1. Look at the gold **Sales** heading on each input sheet. Follow West’s week 1 sale of $2,100 from **West!B2** to **WeeklySales!C5**.
2. Change **East!C2** from 1200 to 1250 and choose **Data > Refresh All**.
3. Check **WeeklySales!C2** for 1250. You still have nine rows. How many of them belong to North?

## Add North to the query

In Excel for Windows, choose **Data > Queries & Connections** and double-click **WeeklySales**. In Power Query Editor, choose **Home > Advanced Editor**. Only the line listing the regions needs to change. Keep the comma after the closing brace.

```diff
-    Regions = {"East", "West", "South"},
+    Regions = {"East", "West", "South", "North"},
```

Choose **Done**, then **Home > Close & Load**. You should now have 12 rows, including $1,600 for North in week 1. Compare your code with [the original query](WeeklySales.pq) or [the four-region version](WithNorth.pq).

| Check | Data rows | Total sales |
| --- | ---: | ---: |
| Original workbook | 9 | $14,400 |
| After correcting East | 9 | $14,450 |
| After adding North with East’s correction still in place | 12 | $19,850 |

If you add North without making the correction, expect $19,800. To reset the exercise, open a fresh copy from the ZIP.

## Add the skill to Copilot in Excel

Choose **one** of these options if your account has access to [custom skills in Excel](https://support.microsoft.com/en-us/excel/copilot/copilot-in-excel-skills).

**Use the sample.** Review [the instructions](append-data-pq/SKILL.md), then open the Copilot pane in Excel. Choose **… > Manage plugins > Custom skills**. Create the OneDrive folder if prompted and open the skills folder. Copy the entire **append-data-pq** folder into it. Keep **SKILL.md** directly inside that folder. If a skill with that name already exists, keep your original and give the new one a unique name in both the folder and the file’s `name` field. Refresh the Custom skills list.

**Make your own.** If you have **@skill-builder**, select it from the **@** menu. You can start with this prompt. Review the instructions before saving.

> @skill-builder Create a skill called append-data-pq. When I name Excel tables, use Power Query to append them by column heading. Keep every row. Put the table names together in one list I can edit. If the headings differ, ask me about them. For a new query, load the result to a new sheet. For an existing query, show me just what to change. Check the row count against the source tables.

## Use the skill

Open a copy of **Start.xlsx** in Excel for the web. It contains only the three original tables. Type **@** in Copilot, select the skill and finish the request.

> @append-data-pq Append East, West and South. Call the query WeeklySales.

Review the preview and choose **Load data** if offered. Check for a query called **WeeklySales** and nine loaded rows. Try the $50 correction above. If Copilot only gives you code, the code still needs to be loaded as a query. **Refresh.xlsx** has a working example.

To ask about an existing report, open a fresh copy of **Refresh.xlsx**. Try this request.

> @append-data-pq Show me what to change in WeeklySales to include North along with East, West and South. Keep all the other steps.

If Copilot needs the current query, paste the code from **Advanced Editor**. Compare the suggestion with [the one-line change](#add-north-to-the-query) before applying it. Editing a saved skill leaves existing queries in place. Once you’ve changed the query, future sales updates just need a refresh.

