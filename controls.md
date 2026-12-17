# Independent business validation

## Reconciliation control

Outcome | Imported rows | Pre-tax exposure (INR)
---|---:|---:
Matched | 47,840 | 0
Missing order | 520 | 8,587,379.20
Missing receipt | 520 | 8,479,932.05
Duplicate invoice | 520 | 7,893,865.01
Quantity | 1,040 | 1,045,062.20
Rate | 520 | 71,372.50
Invalid | 1,040 | 0
Repeated import | 520 | 0
Credit | 520 | 0
Cancelled | 520 | 0
**Total** | **53,560** | **26,077,610.96**

Of 52,000 initial lines, 4,680 have a missing document, quantity or rate difference, invalid input, credit or cancellation. The remaining 47,320 lines match. Splitting 520 of them into two supported bills adds 520 matched records. Appending 520 new IDs with existing supplier, normalized number and line keys plus 520 repeated IDs brings the file to 53,560 rows and 53,040 unique IDs. The 5,720 nonmatches comprise 4,680 exceptions plus 1,040 credits and cancellations.

Of the quantity differences, 520 involve three extra billed units and 520 have four missing delivered units. Another 520 lines have two receipts that add to the full order. Invalid rows split evenly between bad dates and missing rates.

The independent ledger in test_business_rules.py reads raw inputs, tracks available units, and compares each bill to the supported value at the lower of contract and billed rates. It agrees to the paise on every row. A business duplicate is counted once at its full pre-tax amount. A repeated import carries no additional exposure. Precise ground-truth agreement gives 4,680 true positives, zero false positives and zero false negatives (100% precision and recall on seeded cases only). This is a review queue, not an estimate of realized loss.
