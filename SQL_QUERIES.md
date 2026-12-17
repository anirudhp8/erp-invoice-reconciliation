# Analysis workbook

Execute analytics.sql one statement at a time in SQLite against output/analysis.db. Use sqlserver.sql only in an isolated SQL Server instance for a new demo database. Import generated CSVs in dependency order. T-SQL uses SUBSTRING in place of substr.

## 1. Which supplier carries the largest review balance?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, sum(exposure) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 2. Which category has most exceptions?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT category AS segment_key, sum(exceptions) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;
```

## 3. Where are open balances concentrated?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT age AS segment_key, sum(outstanding) AS result FROM FactInvoice GROUP BY age ORDER BY result DESC, segment_key;
```

## 4. Which warehouse shows most quantity differences?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT warehouse AS segment_key, sum(qty_gap) AS result FROM FactInvoice GROUP BY warehouse ORDER BY result DESC, segment_key;
```

## 5. Which item has the most rate exceptions?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT item AS segment_key, sum(case when status='Price' then 1 else 0 end) AS result FROM FactInvoice GROUP BY item ORDER BY result DESC, segment_key;
```

## 6. Which issue contributes most exposure?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT status AS segment_key, sum(exposure) AS result FROM FactInvoice GROUP BY status ORDER BY result DESC, segment_key;
```

## 7. When did billing peak?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT substr(date,1,7) AS segment_key, sum(invoice) AS result FROM FactInvoice GROUP BY substr(date,1,7) ORDER BY result DESC, segment_key;
```

## 8. Which supplier has the biggest overdue balance?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, sum(case when days>0 then outstanding else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 9. Which category holds most duplicates?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT category AS segment_key, sum(case when status='Duplicate' then 1 else 0 end) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;
```

## 10. Which month matched best?

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT substr(date,1,7) AS segment_key, avg(1.0*matched) AS result FROM FactInvoice GROUP BY substr(date,1,7) ORDER BY result DESC, segment_key;
```

## 11. Largest purchase commitment

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, sum(purchase) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 12. Most missing receipts

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT warehouse AS segment_key, sum(case when status='No receipt' then 1 else 0 end) AS result FROM FactInvoice GROUP BY warehouse ORDER BY result DESC, segment_key;
```

## 13. Most credit notes

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, sum(case when status='Credit' then 1 else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 14. Largest average bill

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT category AS segment_key, avg(invoice) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;
```

## 15. Most invalid rows

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, sum(case when status='Invalid' then 1 else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 16. Highest open balance

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT payment AS segment_key, sum(outstanding) AS result FROM FactInvoice GROUP BY payment ORDER BY result DESC, segment_key;
```

## 17. Most repeated business keys

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT supplier, number, line, COUNT(DISTINCT id) AS postings FROM FactInvoice GROUP BY supplier, number, line HAVING COUNT(DISTINCT id)>1 ORDER BY postings DESC, supplier, number, line;
```

## 18. Supplier mismatch share

Compare groups in descending order. The first row is the leading group. Use counts alongside totals when comparing volumes.

```sql
SELECT vendor AS segment_key, avg(1.0*exceptions) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;
```

## 19. Period totals and neighbors

Trace the window partition and order before interpreting the result. Equal values can tie in a rank, while row_id provides a stable tie break.

```sql
WITH series AS (SELECT date, SUM(exposure) AS total FROM FactInvoice GROUP BY date) SELECT *, LAG(total) OVER(ORDER BY date) AS prior_total, LEAD(total) OVER(ORDER BY date) AS next_total, AVG(total) OVER(ORDER BY date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_mean FROM series;
```

## 20. Rank observations within date

Trace the window partition and order before interpreting the result. Equal values can tie in a rank, while row_id provides a stable tie break.

```sql
SELECT date,row_id, RANK() OVER(PARTITION BY date ORDER BY exposure DESC) AS position_rank, ROW_NUMBER() OVER(PARTITION BY date ORDER BY exposure DESC,row_id) AS tie_break FROM FactInvoice;
```