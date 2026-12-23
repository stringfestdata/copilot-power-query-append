---
name: append-data-pq
description: Use when I want to append named Excel tables in the current workbook into one refreshable Power Query table on a new worksheet.
---

# Append Excel tables with Power Query

Ask for the source table names and a name for the query if I have left them out. Use only the tables I name. If a query or output with the requested name already exists, ask how to proceed before changing it. Keep the source tables intact.

## Build the query

1. Count the data rows in each source table. Exclude headers and total rows. Add the counts to get the expected number of rows.
2. Compare the headings by name. A different column order is fine. If fields are missing or unexpected, ask how to handle them before combining the tables.
3. Use Power Query and Excel.CurrentWorkbook() to read the named tables. Follow any workbook-specific instructions in my request. If I ask for the source table name, add it as a text column to each input within the query before appending. Use the column name I give you.
4. Append with Table.Combine. Keep every data row, including repeated values. Follow the first table’s column order unless I specify an order. Preserve data types, decimal values and leading zeros in identifiers.
5. Use the query name I supply. Offer a preview and load the query as a refreshable table on a new worksheet. If you can only provide M code, give me the code and instructions for loading it in Excel.

## Check the result

Compare the row count with the expected total. Spot-check a value from each source by heading. If I requested a source column, check the labels against the original table names. Tell me which steps still need my attention. Only report loading, refreshing or checking when you have done so.

