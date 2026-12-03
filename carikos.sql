-- DATABASE CARIKOS ARAYA (PostgreSQL)
-- File ini dijalankan otomatis oleh website memakai PGlite.
-- Ubah data di sini, upload ke GitHub, website ikut berubah.

-- DATABASE CARIKOS (10 TABEL)

CREATE TABLE kampus (
    id_kampus INT PRIMARY KEY,
    nama_kampus VARCHAR(100),
    alamat VARCHAR(200)
);

CREATE TABLE mahasiswa (
    id_mahasiswa INT PRIMARY KEY,
    id_kampus INT REFERENCES kampus(id_kampus),
    nama VARCHAR(100),
    email VARCHAR(100),
    no_hp VARCHAR(20)
);

CREATE TABLE pemilik (
    id_pemilik INT PRIMARY KEY,
    nama VARCHAR(100),
    no_hp VARCHAR(20),
    terverifikasi VARCHAR(5)
);

CREATE TABLE kos (
    id_kos INT PRIMARY KEY,
    id_pemilik INT REFERENCES pemilik(id_pemilik),
    nama_kos VARCHAR(100),
    alamat VARCHAR(200),
    tipe VARCHAR(10)
);

CREATE TABLE jarak_kampus (
    id_jarak INT PRIMARY KEY,
    id_kos INT REFERENCES kos(id_kos),
    id_kampus INT REFERENCES kampus(id_kampus),
    jarak_km DECIMAL(4,1)
);

CREATE TABLE kamar (
    id_kamar INT PRIMARY KEY,
    id_kos INT REFERENCES kos(id_kos),
    nomor_kamar VARCHAR(10),
    harga_bulan INT,
    status VARCHAR(10)
);

CREATE TABLE fasilitas (
    id_fasilitas INT PRIMARY KEY,
    nama_fasilitas VARCHAR(50)
);

CREATE TABLE kamar_fasilitas (
    id_kf INT PRIMARY KEY,
    id_kamar INT REFERENCES kamar(id_kamar),
    id_fasilitas INT REFERENCES fasilitas(id_fasilitas)
);

CREATE TABLE sewa (
    id_sewa INT PRIMARY KEY,
    id_mahasiswa INT REFERENCES mahasiswa(id_mahasiswa),
    id_kamar INT REFERENCES kamar(id_kamar),
    tgl_mulai DATE,
    tgl_selesai DATE
);

CREATE TABLE pembayaran (
    id_bayar INT PRIMARY KEY,
    id_sewa INT REFERENCES sewa(id_sewa),
    tgl_bayar DATE,
    jumlah INT,
    metode VARCHAR(20)
);


-- ISI DATA

INSERT INTO kampus VALUES (1, 'BINUS @Malang', 'The Araya, Malang');

INSERT INTO mahasiswa VALUES (1, 1, 'Andi Pratama', 'andi@mail.com', '081211110001');
INSERT INTO mahasiswa VALUES (2, 1, 'Bella Sari', 'bella@mail.com', '081211110002');
INSERT INTO mahasiswa VALUES (3, 1, 'Cahyo Nugroho', 'cahyo@mail.com', '081211110003');

INSERT INTO pemilik VALUES (1, 'Pengelola M House', '-', 'Ya');
INSERT INTO pemilik VALUES (2, 'Pemilik University Village', '-', 'Belum');
INSERT INTO pemilik VALUES (3, 'Pengelola Cozy Araya', '-', 'Ya');

INSERT INTO kos VALUES (1, 1, 'M House', 'Araya, Malang', 'Campur');
INSERT INTO kos VALUES (2, 2, 'University Village', 'Cluster University Village, Araya', '-');
INSERT INTO kos VALUES (3, 3, 'Cozy Araya II', 'Cluster Asteria, The Araya', 'Campur');

INSERT INTO jarak_kampus VALUES (1, 1, 1, 0.5);
INSERT INTO jarak_kampus VALUES (2, 2, 1, 0.2);
INSERT INTO jarak_kampus VALUES (3, 3, 1, 1.3);

INSERT INTO kamar VALUES (1, 1, 'Atas', 1600000, 'Terisi');
INSERT INTO kamar VALUES (2, 1, 'Bawah', 1600000, 'Kosong');
INSERT INTO kamar VALUES (3, 2, 'K1', 1500000, 'Terisi');
INSERT INTO kamar VALUES (4, 2, 'K2', 1500000, 'Kosong');
INSERT INTO kamar VALUES (5, 3, 'A1', 1400000, 'Kosong');
INSERT INTO kamar VALUES (6, 3, 'A2', 1400000, 'Terisi');

INSERT INTO fasilitas VALUES (1, 'AC');
INSERT INTO fasilitas VALUES (2, 'WiFi');
INSERT INTO fasilitas VALUES (3, 'Kamar Mandi Dalam');
INSERT INTO fasilitas VALUES (4, 'Kasur');
INSERT INTO fasilitas VALUES (5, 'Parkir');
INSERT INTO fasilitas VALUES (6, 'Water Heater');
INSERT INTO fasilitas VALUES (7, 'TV');
INSERT INTO fasilitas VALUES (8, 'CCTV');
INSERT INTO fasilitas VALUES (9, 'Meja');
INSERT INTO fasilitas VALUES (10, 'Lemari');
INSERT INTO fasilitas VALUES (11, 'Meteran Listrik per Kamar');

INSERT INTO kamar_fasilitas VALUES (1, 1, 1);
INSERT INTO kamar_fasilitas VALUES (2, 1, 2);
INSERT INTO kamar_fasilitas VALUES (3, 1, 3);
INSERT INTO kamar_fasilitas VALUES (4, 1, 4);
INSERT INTO kamar_fasilitas VALUES (5, 1, 6);
INSERT INTO kamar_fasilitas VALUES (6, 1, 9);
INSERT INTO kamar_fasilitas VALUES (7, 1, 10);
INSERT INTO kamar_fasilitas VALUES (8, 2, 1);
INSERT INTO kamar_fasilitas VALUES (9, 2, 2);
INSERT INTO kamar_fasilitas VALUES (10, 2, 3);
INSERT INTO kamar_fasilitas VALUES (11, 2, 4);
INSERT INTO kamar_fasilitas VALUES (12, 2, 6);
INSERT INTO kamar_fasilitas VALUES (13, 2, 9);
INSERT INTO kamar_fasilitas VALUES (14, 2, 10);
INSERT INTO kamar_fasilitas VALUES (15, 3, 4);
INSERT INTO kamar_fasilitas VALUES (16, 3, 11);
INSERT INTO kamar_fasilitas VALUES (17, 4, 4);
INSERT INTO kamar_fasilitas VALUES (18, 4, 11);
INSERT INTO kamar_fasilitas VALUES (19, 5, 1);
INSERT INTO kamar_fasilitas VALUES (20, 5, 2);
INSERT INTO kamar_fasilitas VALUES (21, 5, 4);
INSERT INTO kamar_fasilitas VALUES (22, 5, 5);
INSERT INTO kamar_fasilitas VALUES (23, 5, 6);
INSERT INTO kamar_fasilitas VALUES (24, 5, 7);
INSERT INTO kamar_fasilitas VALUES (25, 5, 8);
INSERT INTO kamar_fasilitas VALUES (26, 6, 1);
INSERT INTO kamar_fasilitas VALUES (27, 6, 2);
INSERT INTO kamar_fasilitas VALUES (28, 6, 4);
INSERT INTO kamar_fasilitas VALUES (29, 6, 5);
INSERT INTO kamar_fasilitas VALUES (30, 6, 6);
INSERT INTO kamar_fasilitas VALUES (31, 6, 7);
INSERT INTO kamar_fasilitas VALUES (32, 6, 8);

INSERT INTO sewa VALUES (1, 2, 1, '2026-08-01', '2027-07-31');
INSERT INTO sewa VALUES (2, 3, 3, '2026-09-01', '2027-02-28');
INSERT INTO sewa VALUES (3, 1, 6, '2026-08-15', '2027-08-14');

INSERT INTO pembayaran VALUES (1, 1, '2026-08-01', 1600000, 'Transfer');
INSERT INTO pembayaran VALUES (2, 1, '2026-09-01', 1600000, 'QRIS');
INSERT INTO pembayaran VALUES (3, 2, '2026-09-01', 1500000, 'Transfer');
INSERT INTO pembayaran VALUES (4, 3, '2026-08-15', 1400000, 'QRIS');


-- 1. CONSTRAINT (aturan data)

-- Kolom wajib diisi (NOT NULL)
ALTER TABLE kampus
    ALTER COLUMN nama_kampus SET NOT NULL;
ALTER TABLE mahasiswa
    ALTER COLUMN id_kampus SET NOT NULL,
    ALTER COLUMN nama SET NOT NULL;
ALTER TABLE pemilik
    ALTER COLUMN nama SET NOT NULL,
    ALTER COLUMN terverifikasi SET NOT NULL;
ALTER TABLE kos
    ALTER COLUMN id_pemilik SET NOT NULL,
    ALTER COLUMN nama_kos SET NOT NULL;
ALTER TABLE jarak_kampus
    ALTER COLUMN id_kos SET NOT NULL,
    ALTER COLUMN id_kampus SET NOT NULL,
    ALTER COLUMN jarak_km SET NOT NULL;
ALTER TABLE kamar
    ALTER COLUMN id_kos SET NOT NULL,
    ALTER COLUMN nomor_kamar SET NOT NULL,
    ALTER COLUMN harga_bulan SET NOT NULL,
    ALTER COLUMN status SET NOT NULL;
ALTER TABLE fasilitas
    ALTER COLUMN nama_fasilitas SET NOT NULL;
ALTER TABLE kamar_fasilitas
    ALTER COLUMN id_kamar SET NOT NULL,
    ALTER COLUMN id_fasilitas SET NOT NULL;
ALTER TABLE sewa
    ALTER COLUMN id_mahasiswa SET NOT NULL,
    ALTER COLUMN id_kamar SET NOT NULL,
    ALTER COLUMN tgl_mulai SET NOT NULL,
    ALTER COLUMN tgl_selesai SET NOT NULL;
ALTER TABLE pembayaran
    ALTER COLUMN id_sewa SET NOT NULL,
    ALTER COLUMN tgl_bayar SET NOT NULL,
    ALTER COLUMN jumlah SET NOT NULL,
    ALTER COLUMN metode SET NOT NULL;

-- Nilai unik
ALTER TABLE mahasiswa ADD CONSTRAINT uq_email UNIQUE (email);
ALTER TABLE jarak_kampus ADD CONSTRAINT uq_kos_kampus UNIQUE (id_kos, id_kampus);
ALTER TABLE kamar_fasilitas ADD CONSTRAINT uq_kamar_fasilitas UNIQUE (id_kamar, id_fasilitas);

-- Nilai yang diperbolehkan (domain)
ALTER TABLE pemilik ADD CONSTRAINT ck_verifikasi CHECK (terverifikasi IN ('Ya', 'Belum'));
ALTER TABLE kos ADD CONSTRAINT ck_tipe CHECK (tipe IN ('Putra', 'Putri', 'Campur', '-'));
ALTER TABLE kamar ADD CONSTRAINT ck_status CHECK (status IN ('Kosong', 'Terisi'));
ALTER TABLE kamar ADD CONSTRAINT ck_harga CHECK (harga_bulan > 0);
ALTER TABLE jarak_kampus ADD CONSTRAINT ck_jarak CHECK (jarak_km >= 0);
ALTER TABLE sewa ADD CONSTRAINT ck_tanggal CHECK (tgl_selesai > tgl_mulai);
ALTER TABLE pembayaran ADD CONSTRAINT ck_jumlah CHECK (jumlah > 0);
ALTER TABLE pembayaran ADD CONSTRAINT ck_metode CHECK (metode IN ('Transfer', 'QRIS', 'Tunai'));


-- 2. VIEW

-- View 1: kamar yang masih kosong, lengkap dengan nama kos dan jarak
CREATE VIEW v_kamar_tersedia AS
SELECT k.nama_kos, km.nomor_kamar, km.harga_bulan, j.jarak_km
FROM kamar km
JOIN kos k ON k.id_kos = km.id_kos
JOIN jarak_kampus j ON j.id_kos = k.id_kos
WHERE km.status = 'Kosong';

-- View 2: ringkasan tiap kos
CREATE VIEW v_ringkasan_kos AS
SELECT k.nama_kos,
       p.terverifikasi AS pemilik_terverifikasi,
       j.jarak_km,
       MIN(km.harga_bulan) AS harga_mulai,
       COUNT(km.id_kamar) AS jumlah_kamar,
       SUM(CASE WHEN km.status = 'Kosong' THEN 1 ELSE 0 END) AS kamar_kosong
FROM kos k
JOIN pemilik p ON p.id_pemilik = k.id_pemilik
JOIN jarak_kampus j ON j.id_kos = k.id_kos
JOIN kamar km ON km.id_kos = k.id_kos
GROUP BY k.nama_kos, p.terverifikasi, j.jarak_km;

-- View 3: daftar fasilitas setiap kamar dalam satu baris
CREATE VIEW v_fasilitas_kamar AS
SELECT k.nama_kos, km.nomor_kamar,
       STRING_AGG(f.nama_fasilitas, ', ' ORDER BY f.id_fasilitas) AS fasilitas
FROM kamar km
JOIN kos k ON k.id_kos = km.id_kos
JOIN kamar_fasilitas kf ON kf.id_kamar = km.id_kamar
JOIN fasilitas f ON f.id_fasilitas = kf.id_fasilitas
GROUP BY k.nama_kos, km.id_kamar, km.nomor_kamar;

-- View 4: riwayat pembayaran mahasiswa
CREATE VIEW v_riwayat_pembayaran AS
SELECT m.nama AS mahasiswa, k.nama_kos, km.nomor_kamar,
       b.tgl_bayar, b.jumlah, b.metode
FROM pembayaran b
JOIN sewa s ON s.id_sewa = b.id_sewa
JOIN mahasiswa m ON m.id_mahasiswa = s.id_mahasiswa
JOIN kamar km ON km.id_kamar = s.id_kamar
JOIN kos k ON k.id_kos = km.id_kos;


-- 3. STORED PROCEDURE

-- SP 1: cari kamar kosong berdasarkan harga maksimal dan jarak maksimal
-- (dibuat sebagai FUNCTION karena mengembalikan tabel hasil)
CREATE FUNCTION sp_cari_kamar(p_harga_max INT, p_jarak_max DECIMAL)
RETURNS TABLE (nama_kos VARCHAR, nomor_kamar VARCHAR,
               harga_bulan INT, jarak_km DECIMAL)
AS $$
BEGIN
    RETURN QUERY
    SELECT v.nama_kos, v.nomor_kamar, v.harga_bulan, v.jarak_km
    FROM v_kamar_tersedia v
    WHERE v.harga_bulan <= p_harga_max
      AND v.jarak_km <= p_jarak_max
    ORDER BY v.harga_bulan;
END;
$$ LANGUAGE plpgsql;

-- SP 2: mahasiswa menyewa kamar (kamar harus kosong)
CREATE PROCEDURE sp_sewa_kamar(p_id_sewa INT, p_id_mahasiswa INT,
                               p_id_kamar INT, p_mulai DATE, p_selesai DATE)
AS $$
BEGIN
    IF (SELECT status FROM kamar WHERE id_kamar = p_id_kamar) <> 'Kosong' THEN
        RAISE EXCEPTION 'Kamar % sudah terisi', p_id_kamar;
    END IF;

    INSERT INTO sewa VALUES (p_id_sewa, p_id_mahasiswa, p_id_kamar, p_mulai, p_selesai);
    UPDATE kamar SET status = 'Terisi' WHERE id_kamar = p_id_kamar;
END;
$$ LANGUAGE plpgsql;

-- SP 3: catat pembayaran; jumlah otomatis sama dengan harga kamar
CREATE PROCEDURE sp_bayar_sewa(p_id_bayar INT, p_id_sewa INT,
                               p_tgl DATE, p_metode VARCHAR)
AS $$
DECLARE
    v_harga INT;
BEGIN
    SELECT km.harga_bulan INTO v_harga
    FROM sewa s JOIN kamar km ON km.id_kamar = s.id_kamar
    WHERE s.id_sewa = p_id_sewa;

    INSERT INTO pembayaran VALUES (p_id_bayar, p_id_sewa, p_tgl, v_harga, p_metode);
END;
$$ LANGUAGE plpgsql;

-- SP 4: sewa selesai, kamar kembali kosong
CREATE PROCEDURE sp_selesai_sewa(p_id_sewa INT)
AS $$
BEGIN
    UPDATE kamar SET status = 'Kosong'
    WHERE id_kamar = (SELECT id_kamar FROM sewa WHERE id_sewa = p_id_sewa);
END;
$$ LANGUAGE plpgsql;
