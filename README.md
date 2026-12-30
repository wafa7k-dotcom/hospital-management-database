# Hospital Management Database

A relational database for a hospital: departments, doctors, nurses, patients, appointments, prescriptions, rooms, bills and visitors. Database course project (IT131), Qassim University.

**14 tables · 6 views · 57 queries · 65 automated tests**

## Run it

Only Python is needed. SQLite comes with it.

```bash
python run.py            # builds the database in memory and prints every result
pip install pytest
python -m pytest
```

## Design

```mermaid
erDiagram
    Department ||--o{ Employee : employs
    Department ||--o{ Ward : has
    Employee ||--o| Doctor : "can be"
    Employee ||--o| Nurse : "can be"
    Employee ||--o| Staff : "can be"
    Ward ||--o{ Nurse : "is staffed by"
    Ward ||--o{ Room : contains
    Patient ||--o{ Appointment : books
    Doctor ||--o{ Appointment : attends
    Room ||--o{ Appointment : hosts
    Patient ||--o{ Medical_Record : has
    Doctor ||--o{ Medical_Record : writes
    Patient ||--o{ Prescription : receives
    Doctor ||--o{ Prescription : writes
    Pharmacy ||--o{ Prescription : supplies
    Patient ||--o{ Bills : pays
    Patient ||--o{ Visitors : receives
    Room ||--o{ Visitors : hosts
```

The database protects its own data. It rejects a bill for an unknown patient, a negative amount, a discharge before admission, and two appointments for one doctor at the same time.

## Files

| File | Contents |
|---|---|
| `sql/01_schema.sql` | Tables, keys and rules |
| `sql/02_sample_data.sql` | Fictional sample data |
| `sql/03_views.sql` | Six views, such as low-stock medicines and total bills per patient |
| `sql/04_queries.sql` | 48 read-only queries |
| `sql/05_changes.sql` | 9 statements that update, delete or rename |
| `run.py` | Runs everything and prints the results |

## About this version

The original SQL survives only as screenshots in the course report. The SQL here was **rewritten** from the report's list of tables and questions, with new sample data, and tested on SQLite. Table details can differ from the original.

The report numbers its questions from 1 to 60. Three of them (37, 38 and 46) repeat earlier ones, so they are not included.
