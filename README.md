# From a Power Query in Excel to a reusable Copilot skill

Read the Stringfest Analytics walkthrough, [If I can refresh Power Query, why would I need a Copilot skill in Excel?](https://stringfestanalytics.com/if-i-can-refresh-power-query-why-would-i-need-a-copilot-skill-in-excel/).

[Download both workbooks, the sample skill and the M code](https://github.com/stringfestdata/copilot-power-query-append/archive/refs/heads/main.zip). Unzip the folder. Both workbooks start with just the source tables. All figures are fictional.

| Open in Excel for the web | What you'll build | Check your work |
| --- | --- | --- |
| [Start.xlsx](Start.xlsx) | A refreshable query called WeeklySales | Nine rows. West has $2,100 in sales for week one. |
| [Stores.xlsx](Stores.xlsx) | A new StoreSales query with the store name on every row | Fifteen rows. The five stores account for all $2,100. |

If you don't have the skills in your Copilot menu, you can [run the example queries in Excel](#run-the-example-queries-in-excel).

## 1. Build and test WeeklySales

In **Start.xlsx**, open Copilot, type **@** and select **get-data** from the menu. For each prompt below, pick the skill first and enter the rest of the prompt after its name.

> @get-data Use Power Query to append the East, West and South Excel tables in this workbook. Match columns by heading and keep every row. Return Region, Week, Sales and AdSpend in that order. Name the query WeeklySales, load it to a new worksheet and check the row count against the three tables. I want to be able to refresh it next week.

Check that the requested data source is the current workbook (**CurrentWorkbook**). Choose **Show preview**. West's week one sales appear in column B of its source table. In the combined preview the $2,100 belongs under Sales in column C. Choose **Load data** and wait for the worksheet to populate.

![WeeklySales preview with nine rows. The fourth row shows West with $2,100 in Sales.](images/weekly-pq-preview.png)

1. On the **East** worksheet, change **C2** from 1200 to 1250.
2. Return to **WeeklySales** and choose **Data > Refresh All**.
3. East's week one sales should now be $1,250. You still have nine rows and West still shows $2,100 for week one.

## 2. Save the instructions

Stay in the same Copilot chat in **Start.xlsx**. Select **@skill-builder**. If you already have a skill named append-data-pq, use a different name throughout the exercise.

> @skill-builder Turn the append we just did into a private skill called append-data-pq. Let me supply the table names and query name each time. Take the column headings and order from the first table. Keep the Power Query, loading and row count instructions. Leave out anything specific to regional sales.

Choose **Show details** beside **SKILL.md**. Check that the skill takes the table names and query name from your request. Look for any instruction that would prevent you from adding a column. In our next workbook, the only way to tell one store from another is by the table name.

![Copilot offers Show details and Save skill for append-data-pq.](images/review-append-skill.png)

I used this follow-up before saving.

> Please revise append-data-pq before I save it. If I ask for a source column, add the name of each Excel table to its rows before appending. Let me name the column. Otherwise leave the columns alone.

Review the new instructions and choose **Save skill**. If you've saved your own version, skip the sample installation below.

## 3. Run the skill in Stores.xlsx

Open **Stores.xlsx** in Excel for the web. If the skill doesn't show up when you type **@**, open **… > Manage plugins > Custom skills**, choose **Refresh** and make sure the switch beside **append-data-pq** is on.

Select the saved skill in a new chat.

> @append-data-pq Append Portland, Salem, Eugene, Bend and Medford. Call the query StoreSales. Add a Store column with the name of the table each row came from.

Check the preview, then choose **Load data**. Look for three rows per store. Filter to week one and compare the sales with West in the first workbook.

![Power Query preview with three weeks of sales for each of five stores.](images/store-sales-preview.png)

| Store | Week 1 sales |
| --- | ---: |
| Portland | $600 |
| Salem | $400 |
| Eugene | $500 |
| Bend | $350 |
| Medford | $250 |
| **West** | **$2,100** |

Weeks two and three should total $2,200 and $2,400. Clear the week filter before you continue.

## 4. Which store accounted for a third of the increase?

West's sales rose by $300 from week one to week three. Select a cell in the **StoreSales** table and choose **Insert > PivotTable**. Put **Store** in Rows, **Week** in Columns and **Sales** in Values. Make sure the PivotTable shows **Sum of Sales**. Compare the first and third weeks for each store.

<details>
<summary>Check your answer</summary>

Portland went from $600 to $700. Its $100 increase accounts for one third of the $300 increase across the five stores. Each of the other four stores gained $50.

</details>

For more practice exploring data in Excel, follow along with George Mount's LinkedIn Learning course, [Excel with Copilot: AI-Driven Data Analysis](https://www.linkedin.com/learning/excel-with-copilot-ai-driven-data-analysis).

### Optional refresh check

Change **Bend!B2** from 350 to 375, then refresh **StoreSales**. Week one sales now total $2,125. If you built a PivotTable, refresh it after the query finishes. Each workbook reads its own tables, so the regional workbook stays as it was. To restore the example, change **Bend!B2** back to 350 and refresh again.

## Use the sample skill

If you prefer to start with a file, [review the sample instructions](append-data-pq/SKILL.md). This example follows the same workflow as the skill built in the walkthrough. The wording Skill Builder generates can vary.

1. In Copilot in Excel, open **… > Manage plugins > Custom skills**.
2. Create the skills folder if prompted, then follow the **skills folder** link to OneDrive.
3. Copy the **append-data-pq** folder from the download into the skills folder. Keep **SKILL.md** directly inside it. If the name is taken, keep your existing skill and use a unique name in both the copied folder and its `name` field.
4. Refresh the list, check the switch next to your skill and return to **Stores.xlsx**. [Microsoft's guide to custom skills](https://support.microsoft.com/en-us/excel/copilot/copilot-in-excel-skills) covers setup and availability.

## Run the example queries in Excel

Use fresh copies of the workbooks. These are reference queries, so Copilot may give its steps different names.

1. In Excel for Windows, open the workbook. Choose **Data > Get Data > From Other Sources > Blank Query**.
2. In Power Query Editor, choose **Home > Advanced Editor**. Replace the starter text with the contents of [WeeklySales.pq](WeeklySales.pq) for **Start.xlsx** or [StoreSales.pq](StoreSales.pq) for **Stores.xlsx**. You can open the .pq files in a text editor.
3. Choose **Done**. In Query Settings, name the query **WeeklySales** or **StoreSales**, respectively. Choose **Home > Close & Load**.
4. Check the rows and try the correction in the appropriate workbook. To start over, extract fresh copies from the ZIP.
