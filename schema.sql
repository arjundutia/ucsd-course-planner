CREATE TABLE courses (
    id INTEGER PRIMARY KEY,
    code TEXT NOT NULL UNIQUE CHECK (LENGTH(TRIM(code)) > 0),
    title TEXT NOT NULL,
    department TEXT NOT NULL,
    units INTEGER NOT NULL CHECK (units > 0)
);