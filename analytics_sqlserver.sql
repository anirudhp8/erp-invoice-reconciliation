-- Which supplier carries the largest review balance?
SELECT vendor AS segment_key, sum(exposure) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Which category has most exceptions?
SELECT category AS segment_key, sum(exceptions) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;

-- Where are open balances concentrated?
SELECT age AS segment_key, sum(outstanding) AS result FROM FactInvoice GROUP BY age ORDER BY result DESC, segment_key;

-- Which warehouse shows most quantity differences?
SELECT warehouse AS segment_key, sum(qty_gap) AS result FROM FactInvoice GROUP BY warehouse ORDER BY result DESC, segment_key;

-- Which item has the most rate exceptions?
SELECT item AS segment_key, sum(case when status='Price' then 1 else 0 end) AS result FROM FactInvoice GROUP BY item ORDER BY result DESC, segment_key;

-- Which issue contributes most exposure?
SELECT status AS segment_key, sum(exposure) AS result FROM FactInvoice GROUP BY status ORDER BY result DESC, segment_key;

-- When did billing peak?
SELECT CONVERT(char(7),[date],126) AS segment_key, sum(invoice) AS result FROM FactInvoice GROUP BY CONVERT(char(7),[date],126) ORDER BY result DESC, segment_key;

-- Which supplier has the biggest overdue balance?
SELECT vendor AS segment_key, sum(case when days>0 then outstanding else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Which category holds most duplicates?
SELECT category AS segment_key, sum(case when status='Duplicate' then 1 else 0 end) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;

-- Which month matched best?
SELECT CONVERT(char(7),[date],126) AS segment_key, avg(1.0*matched) AS result FROM FactInvoice GROUP BY CONVERT(char(7),[date],126) ORDER BY result DESC, segment_key;

-- Largest purchase commitment
SELECT vendor AS segment_key, sum(purchase) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Most missing receipts
SELECT warehouse AS segment_key, sum(case when status='No receipt' then 1 else 0 end) AS result FROM FactInvoice GROUP BY warehouse ORDER BY result DESC, segment_key;

-- Most credit notes
SELECT vendor AS segment_key, sum(case when status='Credit' then 1 else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Largest average bill
SELECT category AS segment_key, avg(invoice) AS result FROM FactInvoice GROUP BY category ORDER BY result DESC, segment_key;

-- Most invalid rows
SELECT vendor AS segment_key, sum(case when status='Invalid' then 1 else 0 end) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Highest open balance
SELECT payment AS segment_key, sum(outstanding) AS result FROM FactInvoice GROUP BY payment ORDER BY result DESC, segment_key;

-- Most repeated business keys
SELECT supplier, number, line, COUNT(DISTINCT id) AS postings FROM FactInvoice GROUP BY supplier, number, line HAVING COUNT(DISTINCT id)>1 ORDER BY postings DESC, supplier, number, line;

-- Supplier mismatch share
SELECT vendor AS segment_key, avg(1.0*exceptions) AS result FROM FactInvoice GROUP BY vendor ORDER BY result DESC, segment_key;

-- Period totals and neighbors
WITH series AS (SELECT date, SUM(exposure) AS total FROM FactInvoice GROUP BY date) SELECT *, LAG(total) OVER(ORDER BY date) AS prior_total, LEAD(total) OVER(ORDER BY date) AS next_total, AVG(1.0*total) OVER(ORDER BY date ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_mean FROM series;

-- Rank observations within date
SELECT date,row_id, RANK() OVER(PARTITION BY date ORDER BY exposure DESC) AS position_rank, ROW_NUMBER() OVER(PARTITION BY date ORDER BY exposure DESC,row_id) AS tie_break FROM FactInvoice;