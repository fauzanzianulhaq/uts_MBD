
INSERT INTO salam.mahasiswa_constraint (nim, nama, jurusan, umur)
VALUES ('231051002', 'Siti Aminah', 'Sistem Informasi', 21);


INSERT INTO salam.mahasiswa_constraint (nim, nama, jurusan, umur)
VALUES ('231051002', 'Siti Aminah', 'Sistem Informasi', 21);


INSERT INTO salam.mahasiswa_constraint (nim, nama, jurusan, umur)
VALUES ('231051003', 'Andi', 'TI', -5);
-- 1️⃣ Baca tabel
SELECT * FROM "salam".mahasiswa;



INSERT INTO salam.mahasiswa VALUES ('231051005', 'Ani', 'Sistem Informasi', 21);


UPDATE salam.mahasiswa SET nama = 'Ani Rahma' WHERE nim = '231051005';


DELETE FROM salam.mahasiswa WHERE nim = '231051005';


CREATE TABLE salam.test_backend (id INT);
CREATE TABLE "salam".mahasiswa (
    nim VARCHAR(20),
    nama VARCHAR(100),
    jurusan VARCHAR(50),
    umur INT
);
SELECT * FROM pg_roles WHERE rolname = 'backend_dev';

SELECT rolname, rolsuper, rolcreaterole, rolcreatedb, rolcanlogin
FROM pg_roles
WHERE rolname IN ('backend_dev', 'bi_dev', 'data_engineer');

-- Beri akses koneksi ke database
GRANT CONNECT ON DATABASE uts_fauzanzianulhaq TO backend_dev, bi_dev, data_engineer;

-- Beri hak akses penggunaan schema SALAM
GRANT USAGE ON SCHEMA "SALAM" TO backend_dev, bi_dev, data_engineer;


-- ===== A. Role untuk backend_dev (CRUD semua tabel) =====
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA "SALAM" TO backend_dev;

-- Agar user backend_dev otomatis punya akses CRUD pada tabel baru nanti
ALTER DEFAULT PRIVILEGES IN SCHEMA "SALAM"
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;



-- ===== B. Role untuk bi_dev (hanya bisa read/select) =====
GRANT SELECT ON ALL TABLES IN SCHEMA "SALAM" TO bi_dev;

-- Agar user bi_dev otomatis dapat hak SELECT untuk tabel baru
ALTER DEFAULT PRIVILEGES IN SCHEMA "SALAM"
GRANT SELECT ON TABLES TO bi_dev;



-- ===== C. Role untuk data_engineer =====
-- Bisa CREATE objek di schema
GRANT CREATE ON SCHEMA "SALAM" TO data_engineer;

-- Bisa CRUD semua tabel
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA "SALAM" TO data_engineer;

-- Agar user data_engineer otomatis punya akses penuh ke tabel baru
ALTER DEFAULT PRIVILEGES IN SCHEMA "SALAM"
GRANT ALL ON TABLES TO data_engineer;

INSERT INTO salam.mahasiswa VALUES ('231051005', 'Ani', 'Sistem Informasi', 21);
select * from "salam".mahasiswa;
SELECT rolname, rolsuper, rolcreaterole, rolcreatedb, rolcanlogin
FROM pg_roles
WHERE rolname IN ('backend_dev', 'bi_dev', 'data_engineer');