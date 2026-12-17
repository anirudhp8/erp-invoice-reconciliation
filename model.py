import sqlite3

import numpy as np
import pandas as pd


def generate(root, n=52000):
    rng = np.random.default_rng(81)
    i = np.arange(n)

    def pick(a, b):
        return rng.integers(a, b, n)

    day = pd.Timestamp("2024-01-01") + pd.to_timedelta(i * 720 // n, unit="D")
    item = pick(1, 601)
    qty = pick(10, 101)
    rate = 1000 + item * 91
    po = pd.DataFrame(
        dict(
            line=i,
            po=i // 2,
            item=item,
            description="Component " + pd.Series(item).astype(str),
            category=np.take(["Steel", "Electrical", "Tools", "Plastic"], item % 4),
            warehouse=i // 2 % 5,
            supplier=i // 2 % 120,
            ordered=qty,
            rate=rate,
            order_date=day,
        )
    )
    vendors = pd.DataFrame(
        {"supplier": range(120), "vendor": [f"Industries {x:03}" for x in range(120)]}
    )
    vendors.to_excel(root / "vendors.xlsx", index=False)
    k = i % 100
    received = qty - (k == 6) * 4
    gr = pd.DataFrame(dict(line=i, received=received, receipt_date=day + pd.Timedelta(days=3)))

    def split(df, col, mask):
        other = df[mask].copy()
        other[col] = 4
        df.loc[mask, col] -= 4
        return pd.concat([df, other], ignore_index=True)

    gr = split(gr, "received", k == 7)
    gr["receipt"] = gr.index
    with sqlite3.connect(root / "erp.db") as db:
        po[k != 1].to_sql("orders", db, index=False, if_exists="replace")
        gr[gr.line % 100 != 2].to_sql("receipts", db, index=False, if_exists="replace")
    inv = pd.DataFrame(
        dict(
            line=i,
            supplier=i // 2 % 120,
            number=" inv-" + pd.Series(i).astype(str) + " ",
            date=(day + pd.Timedelta(days=5)).astype(str),
            due=(day + pd.Timedelta(days=35)).astype(str),
            billed=qty + 3 * (k == 3),
            price=rate + 250 * (k == 4),
            payment=np.where(pick(0, 10) < 3, "Open", "Paid"),
        )
    )
    inv.loc[k == 5, "date"] = "bad"
    inv.loc[k == 9, "price"] = np.nan
    inv.loc[k == 10, "billed"] = -2
    inv.loc[k == 11, "payment"] = "Cancelled"
    inv = split(inv, "billed", k == 8)
    inv.loc[n:, "number"] += "B"
    inv = pd.concat([inv, inv[inv.line % 100 == 12]], ignore_index=True)
    inv["id"] = inv.index
    inv = pd.concat([inv, inv[inv.line % 100 == 13]], ignore_index=True)
    inv["gst"] = (inv.price * inv.billed * 18 + 50) // 100
    inv["amount"] = inv.price * inv.billed + inv.gst
    inv.to_csv(root / "invoices.csv", index=False)
    labels = {
        1: "No order",
        2: "No receipt",
        3: "Quantity",
        4: "Price",
        5: "Invalid",
        6: "Quantity",
        9: "Invalid",
        10: "Credit",
        11: "Cancelled",
    }
    expected = inv.line.mod(100).map(labels).fillna("Matched")
    expected.loc[n + (k == 8).sum() :] = "Duplicate"
    expected.iloc[len(inv) - (k == 13).sum() :] = "Reimport"
    expected.rename("status").to_csv(root / "truth.csv", index=False)


def build(root, cfg):
    if min(cfg["units"], cfg["paise"]) < 0:
        raise ValueError("Tolerances must be nonnegative")
    if not (root / "invoices.csv").exists():
        generate(root)
    with sqlite3.connect(root / "erp.db") as db:
        po = pd.read_sql("select * from orders", db)
        gr = pd.read_sql("select * from receipts", db)
    inv = pd.read_csv(root / "invoices.csv")
    inv.number = inv.number.str.strip().str.upper().replace("", pd.NA)
    for field in ("billed", "price", "gst", "amount"):
        raw = pd.to_numeric(inv[field], errors="coerce")
        inv[field] = raw.where(raw.mod(1).eq(0))
    inv.due = pd.to_datetime(inv.due, errors="coerce").dt.strftime("%Y-%m-%d")
    imp = inv.id.duplicated()
    dup = inv.duplicated(["supplier", "number", "line"])
    f = (
        inv.merge(po, on=["line", "supplier"], how="left", validate="m:1")
        .merge(
            gr.groupby("line", as_index=False).received.sum(), how="left", on="line", validate="m:1"
        )
        .merge(pd.read_excel(root / "vendors.xlsx"), on="supplier", how="left", validate="m:1")
    )
    f.date = pd.to_datetime(f.date, errors="coerce")
    invalid = (
        f[["date", "price", "billed", "number", "vendor", "id", "line", "gst", "amount", "due"]]
        .isna()
        .any(axis=1)
        | (f.price <= 0)
        | f.billed.eq(0)
        | f.amount.ne(f.price * f.billed + f.gst)
        | ~f.payment.isin(["Paid", "Open", "Cancelled"])
    )
    f["status"] = np.select(
        [
            imp,
            f.payment.eq("Cancelled"),
            invalid,
            dup,
            f.billed.lt(0),
            f.ordered.isna(),
            f.received.isna(),
        ],
        ["Reimport", "Cancelled", "Invalid", "Duplicate", "Credit", "No order", "No receipt"],
        "Matched",
    )
    valid = f.status.eq("Matched")
    for c in ["billed", "price", "rate", "received", "ordered", "amount", "gst"]:
        f[c] = f[c].fillna(0).astype("int64")
    f["limit_qty"] = np.minimum(f.received, f.ordered)
    f["cumulative"] = f.billed.where(valid, 0).groupby(f.line).cumsum()
    f["qty_gap"] = np.minimum((f.cumulative - f.limit_qty).clip(lower=0), f.billed).where(valid, 0)
    f["rate_gap"] = (f.price - f.rate).where(valid, 0)
    q = valid & (f.cumulative - f.limit_qty).gt(cfg["units"])
    p = f.rate_gap.abs().gt(cfg["paise"])
    f.loc[p, "status"] = "Price"
    f.loc[q, "status"] = "Quantity"
    gross = f.billed * f.price
    extra = np.minimum(f.qty_gap, f.billed).where(q, 0)
    f["exposure"] = (
        np.select(
            [f.status.isin(["Duplicate", "No order", "No receipt"]), valid],
            [gross, extra * f.price + (f.billed - extra) * f.rate_gap.clip(lower=0).where(p, 0)],
            0,
        )
        / 100
    )
    posted = ~f.status.isin(["Reimport", "Invalid", "Cancelled"])
    f["invoice"] = f.amount.where(posted, 0) / 100
    f["purchase"] = (f.ordered * f.rate).where(~f.line.duplicated(), 0) / 100
    f["outstanding"] = f.invoice.where(f.payment.eq("Open"), 0)
    f["days"] = (pd.Timestamp(cfg["as_of"]) - pd.to_datetime(f.due)).dt.days
    f["age"] = pd.cut(
        f.days, [-np.inf, 0, 30, 90, np.inf], labels=["Current", "1-30", "31-90", "91+"]
    ).astype(str)
    f["matched"] = f.status.eq("Matched").astype(int)
    f["exceptions"] = f.status.isin(
        ["Duplicate", "Price", "Quantity", "No order", "No receipt", "Invalid", "Reimport"]
    ).astype(int)
    f["row_id"] = f.index
    return dict(
        FactInvoice=f,
        Orders=po,
        Receipts=gr,
        DimSupplier=f[["supplier", "vendor"]].drop_duplicates(),
    )
