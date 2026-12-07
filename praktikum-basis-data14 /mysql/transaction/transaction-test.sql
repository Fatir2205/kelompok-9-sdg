START TRANSACTION;

UPDATE pemantauan_lalin 
SET status_kepadatan = 'Padat Merayap', total_kendaraan = 420 
WHERE id_ruas = 1;

-- Cek hasil sementara
SELECT * FROM pemantauan_lalin WHERE id_ruas = 1;

COMMIT;
-- Hasil: Perubahan permanen tersimpan di database.

START TRANSACTION;

UPDATE pemantauan_lalin 
SET kecepatan_rata_rata = 0 
WHERE id_ruas = 5;

-- Ditemukan kesalahan, batalkan transaksi
ROLLBACK;
-- Hasil: Data kembali ke kondisi semula sebelum transaksi dimulai.

START TRANSACTION;

UPDATE pemantauan_lalin 
SET total_kendaraan = 400 
WHERE id_ruas = 1;

UPDATE ruas_jalan 
SET lebar_jalan = 14.0 
WHERE id_ruas = 1;

COMMIT;
-- Hasil: Seluruh perubahan ganda berhasil disimpan secara konsisten.

