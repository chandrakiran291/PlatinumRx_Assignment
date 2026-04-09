-- CLINICS TABLE
CREATE TABLE clinics (
    cid TEXT PRIMARY KEY,
    clinic_name TEXT,
    city TEXT,
    state TEXT,
    country TEXT
);

-- CUSTOMER TABLE
CREATE TABLE customer (
    uid TEXT PRIMARY KEY,
    name TEXT,
    mobile TEXT
);

-- CLINIC SALES TABLE
CREATE TABLE clinic_sales (
    oid TEXT PRIMARY KEY,
    uid TEXT,
    cid TEXT,
    amount REAL,
    datetime TEXT,
    sales_channel TEXT
);

-- EXPENSES TABLE
CREATE TABLE expenses (
    eid TEXT PRIMARY KEY,
    cid TEXT,
    description TEXT,
    amount REAL,
    datetime TEXT
);

-- INSERT DATA
INSERT INTO clinics VALUES
('c1','XYZ Clinic','Delhi','Delhi','India'),
('c2','ABC Clinic','Mumbai','Maharashtra','India');

INSERT INTO customer VALUES
('u1','John','9999999999'),
('u2','Jane','8888888888');

INSERT INTO clinic_sales VALUES
('o1','u1','c1',2000,'2021-01-10','online'),
('o2','u2','c1',3000,'2021-01-15','offline'),
('o3','u1','c2',1500,'2021-02-10','online');

INSERT INTO expenses VALUES
('e1','c1','Medicines',1000,'2021-01-12'),
('e2','c2','Equipment',500,'2021-02-15');