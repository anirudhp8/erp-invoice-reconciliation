import sqlite3
from pathlib import Path

import openpyxl
import pandas as pd

root = Path("output")


def test_store():
    with sqlite3.connect(root / "analysis.db") as db:
        assert db.execute("pragma integrity_check").fetchone()[0] == "ok"
        assert db.execute("select count(*) from overview").fetchone()[0] > 100
        for query in Path("analytics.sql").read_text().split(";"):
            if query.strip():
                db.execute(query).fetchmany(3)


def test_workbook():
    wb = openpyxl.load_workbook(root / "report.xlsx", read_only=True, data_only=True)
    assert wb["Executive Summary"]["B2"].value > 100
    assert len(wb.sheetnames) >= 4
    wb.close()


def test_pages():
    from streamlit.testing.v1 import AppTest

    app = AppTest.from_file("app.py", default_timeout=60).run()
    assert not app.exception
    for page in app.radio[0].options[1:]:
        app.radio[0].set_value(page).run()
        assert not app.exception
    app.radio[0].set_value(app.radio[0].options[0]).run()
    app.multiselect[0].select(app.multiselect[0].options[0]).run()
    assert not app.exception
    app.text_input[0].set_value("IMPOSSIBLE999").run()
    assert app.warning
    app.button[0].click().run()
    assert not app.exception and app.metric


def test_truth():
    f = pd.read_csv(root / "FactInvoice.csv")
    expected = pd.read_csv(root / "truth.csv")
    assert len(f) >= 50000 and f.status.equals(expected.status)
    assert f.vendor.nunique() >= 100
    assert f.item.nunique() >= 500
    assert f[f.status == "Reimport"].invoice.sum() == 0
    assert (f.loc[f.line % 100 == 8, "qty_gap"] == 0).all()
    assert (f[f.status == "Price"].exposure == f[f.status == "Price"].billed * 2.5).all()
    assert (f.exposure >= 0).all()
    assert f[f.status == "Invalid"].invoice.sum() == 0
    assert f.loc[f.status == "Credit", "invoice"].max() < 0
    assert (f[f.line % 100 == 7].received == f[f.line % 100 == 7].ordered).all()


def test_tolerance(tmp_path):
    from model import build, generate

    generate(tmp_path, 200)
    f = build(tmp_path, dict(units=4, paise=250, as_of="2025-12-31"))["FactInvoice"]
    assert not f.status.isin(["Price", "Quantity"]).any()
