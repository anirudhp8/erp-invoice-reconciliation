import csv
import sqlite3
from collections import Counter
from decimal import Decimal
from pathlib import Path


def test_independent_ledger():
    root = Path("output")
    with sqlite3.connect(root / "erp.db") as db:
        orders = {
            line: (qty, price)
            for line, qty, price in db.execute("SELECT line,ordered,rate FROM orders")
        }
        receipts = Counter()
        deliveries = Counter()
        for line, qty in db.execute("SELECT line,received FROM receipts"):
            receipts[line] += qty
            deliveries[line] += 1
    with (
        open(root / "invoices.csv") as raw,
        open(root / "FactInvoice.csv") as facts,
        open(root / "truth.csv") as truth,
    ):
        ids = set()
        keys = set()
        billed = Counter()
        counts = Counter()
        amounts = Counter()
        tp = fp = fn = splits = 0
        for row, out, label in zip(*map(csv.DictReader, [raw, facts, truth]), strict=True):
            status = out["status"]
            counts[status] += 1
            actual = bool(int(out["exceptions"]))
            expected = label["status"] not in {"Matched", "Cancelled", "Credit"}
            tp += actual and expected
            fp += actual and not expected
            fn += expected and not actual
            assert status == label["status"]
            key = (row["supplier"], row["number"].strip().upper(), row["line"])
            line = int(row["line"])
            n = int(row["billed"])
            price = int(Decimal(row["price"] or 0))
            exposure = 0
            if row["id"] in ids:
                assert status == "Reimport"
            elif key in keys:
                assert status == "Duplicate"
                exposure = n * price
            elif row["payment"] != "Cancelled" and row["date"] != "bad" and price and n > 0:
                if line not in orders or line not in receipts:
                    exposure = n * price
                else:
                    ordered, rate = orders[line]
                    available = max(0, min(ordered, receipts[line]) - billed[line])
                    # Compare entire charge with supported value, once per posting.
                    exposure = n * price - min(available, n) * min(rate, price)
                    splits += billed[line] > 0
                    billed[line] += n
            keys.add(key)
            ids.add(row["id"])
            assert Decimal(out["exposure"]) * 100 == exposure
            amounts[status] += exposure
    assert sum(v > 1 for v in deliveries.values()) == splits == 520
    assert tp and fp == fn == 0
    print(counts, amounts, tp, fp, fn, len(ids), sum(amounts.values()))
