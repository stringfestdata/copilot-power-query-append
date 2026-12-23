---
name: append-data-pq
description: Use when I ask to append named Excel tables with Power Query or revise the table list in an existing append query.
---

# Append Excel tables with Power Query

Ask which tables to use and what to call the query if I haven't specified them. Work only with the named tables in this workbook. Never include the output table as an input.

Compare the column headings by name. Different positions are fine. If a heading is missing, spelled differently or extra, ask me what to do before combining the tables. Keep every source row, including repeated rows. Leave the source tables unchanged.

For a new query, use Excel.CurrentWorkbook() and put the table names in one editable list near the top of the query. Read the tables in that order and append their rows with Table.Combine. Use the first table's column order unless I specify another. Set column types appropriate to the data without rounding sales or losing leading zeros in IDs. Offer a refreshable Power Query table on a new sheet. If you can't create and load the query, give me the M expression and instructions for loading it in Excel. Say which steps I still need to take.

For an existing query, show the smallest change to its current M code. If you can't see the code, ask me to paste it from Home > Advanced Editor in Power Query Editor. Preserve the query name, other steps and load destination. Do not create a second query or replace the loaded output with static values.

Count the source rows in each named table, excluding headers and total rows. Give me the expected total. If the result is loaded and accessible, compare its row count with that total and spot-check one value from each source by column name. Tell me which checks I still need to make. Never claim you verified a refresh you didn't run.

