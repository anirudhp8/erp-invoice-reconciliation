# Findings from the seeded demonstration

[Independent control totals](controls.md)

Run the numbered statements in analytics.sql against output/analysis.db. Results show the leading group with ties broken by key. All inferences are hypotheses.

## 1. Which supplier carries the largest review balance?

Grouping by vendor and ranking sum(exposure) gives **Industries 020** at **936,506.1600**. Large purchasing volume could explain the pattern. Prioritise document checks. The synthetic ranking cannot establish cause or commercial impact.

## 2. Which category has most exceptions?

Grouping by category and ranking sum(exceptions) gives **Plastic** at **1,060.0000**. High transaction count could explain the pattern. Audit master data. The synthetic ranking cannot establish cause or commercial impact.

## 3. Where are open balances concentrated?

Grouping by age and ranking sum(outstanding) gives **91+** at **234,595,401.2700**. Long payment cycles could explain the pattern. Review due dates. The synthetic ranking cannot establish cause or commercial impact.

## 4. Which warehouse shows most quantity differences?

Grouping by warehouse and ranking sum(qty_gap) gives **3.0** at **2,080.0000**. Partial receipts could explain the pattern. Confirm delivery cutoffs. The synthetic ranking cannot establish cause or commercial impact.

## 5. Which item has the most rate exceptions?

Grouping by item and ranking sum(case when status='Price' then 1 else 0 end) gives **80.0** at **4.0000**. Stale rates could explain the pattern. Verify contracts. The synthetic ranking cannot establish cause or commercial impact.

## 6. Which issue contributes most exposure?

Grouping by status and ranking sum(exposure) gives **No order** at **8,587,379.2000**. Missing evidence could explain the pattern. Route for investigation. The synthetic ranking cannot establish cause or commercial impact.

## 7. When did billing peak?

Grouping by substr(date,1,7) and ranking sum(invoice) gives **2025-08** at **41,302,088.0700**. Order timing could explain the pattern. Plan payment capacity. The synthetic ranking cannot establish cause or commercial impact.

## 8. Which supplier has the biggest overdue balance?

Grouping by vendor and ranking sum(case when days>0 then outstanding else 0 end) gives **Industries 043** at **2,975,898.6400**. Late approvals could explain the pattern. Reconcile statements. The synthetic ranking cannot establish cause or commercial impact.

## 9. Which category holds most duplicates?

Grouping by category and ranking sum(case when status='Duplicate' then 1 else 0 end) gives **Tools** at **144.0000**. Resubmissions could explain the pattern. Check posting controls. The synthetic ranking cannot establish cause or commercial impact.

## 10. Which month matched best?

Grouping by substr(date,1,7) and ranking avg(1.0*matched) gives **2024-06** at **0.9049**. Different mix could explain the pattern. Compare receiving practices. The synthetic ranking cannot establish cause or commercial impact.
