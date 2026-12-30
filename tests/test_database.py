import sqlite3
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).parents[1]))
from run import build, statements  # noqa: E402

READS = {n: sql for n, _, sql in statements("04_queries.sql")}
CHANGES = {n: sql for n, _, sql in statements("05_changes.sql")}
REPEATED = {37, 38, 46}  # the report lists Q31, Q32 and Q13 twice


@pytest.fixture
def db():
    return build()


def test_schema_and_query_list_are_complete(db):
    kinds = dict(db.execute("SELECT type, COUNT(*) FROM sqlite_master WHERE sql NOT NULL GROUP BY type"))
    assert kinds["table"] == 14 and kinds["view"] == 6
    assert set(READS) | set(CHANGES) | REPEATED == set(range(1, 61))
    assert not set(READS) & set(CHANGES)


@pytest.mark.parametrize("number", sorted(READS))
def test_every_read_query_returns_rows(db, number):
    assert db.execute(READS[number]).fetchall()


@pytest.mark.parametrize(
    "number, first_column",
    [
        (1, {"002760", "003015"}),
        (3, {"001871", "002508"}),
        (9, {"001098", "001871", "002508", "002527", "002760"}),
        (17, {"Cardiology"}),
        (20, {"002508"}),
        (30, {"001871", "001098"}),
        (33, {"Dermatology"}),
        (40, {"001098", "003015"}),
        (44, {98000}),
        (56, {"001"}),
        (60, {"002527", "001098"}),
    ],
)
def test_expected_results(db, number, first_column):
    assert {row[0] for row in db.execute(READS[number])} == first_column


def test_changes(db):
    for sql in CHANGES.values():
        db.execute(sql)
    assert dict(db.execute("SELECT VisitorNo, VisitTime FROM Guests")) == {
        "002": "11:00", "003": "09:00", "005": "13:00"}
    assert not db.execute("SELECT * FROM Bills WHERE PatientFile = '002760'").fetchall()
    assert db.execute("SELECT Surname, Address FROM Employee LIMIT 1").fetchone() == ("Talal", None)
    assert db.execute("SELECT * FROM Top_Paid_Employees").fetchall()


@pytest.mark.parametrize(
    "sql",
    [
        "INSERT INTO Bills VALUES ('X', 'no-patient', 1, '2023-01-01')",
        "INSERT INTO Bills VALUES ('X', '001871', -1, '2023-01-01')",
        "INSERT INTO Appointment VALUES ('X', '002527', 'DR01', 'R001', '2023-10-01', '12:00')",
        "UPDATE Medical_Record SET DischargeDate = '2020-01-01' WHERE RecordID = 'MR01'",
    ],
)
def test_bad_data_is_rejected(db, sql):
    with pytest.raises(sqlite3.IntegrityError):
        db.execute(sql)
