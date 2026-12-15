USE navimdn_db;
CREAT
-- 1a. Menambah lokasi tujuan baru (Plaza Madiun)
INSERT INTO lokasi (nama_lokasi, alamat, latitude, longitude) 
VALUES ('Plaza Madiun', 'Jl. Pahlawan No.38-40, Pangongangan, Kec. Manguharjo, Kota Madiun', -7.62815000, 111.52345000);

-- 1b. Mencatat kondisi kepadatan terbaru pada Jl. Pahlawan (id_ruas = 1)
INSERT INTO kepadatan (id_ruas, tingkat_kepadatan, jumlah_kendaraan, kecepatan_rata2, waktu) 
VALUES (1, 'Kuning', 60, 28.50, '2026-12-15 08:15:00');


READ
-- 2a. Melihat status kepadatan jalan terkini beserta nama dan jenis jalannya (JOIN)
SELECT 
    r.nama_ruas, 
    r.jenis_jalan, 
    k.tingkat_kepadatan, 
    k.jumlah_kendaraan, 
    k.kecepatan_rata2, 
    k.waktu
FROM kepadatan k
JOIN ruas_jalan r ON k.id_ruas = r.id_ruas
ORDER BY k.waktu DESC;

-- 2b. Menyaring ruas jalan yang LAYAK dijadikan rute alternatif (Lebar >= 3m & bukan Gang sesuai KNF-11)
SELECT id_ruas, nama_ruas, jenis_jalan, lebar_jalan, kecepatan_normal
FROM ruas_jalan
WHERE lebar_jalan >= 3.00 
  AND jenis_jalan != 'Gang';

-- 2c. Melihat daftar rute pada perjalanan aktif (id_perjalanan = 1) beserta urutan ruas jalannya
SELECT 
    p.id_perjalanan,
    l.nama_lokasi AS tujuan,
    rt.jenis_rute,
    rt.total_jarak,
    rt.eta AS estimasi_menit,
    rt.status_dipilih,
    dr.urutan,
    rj.nama_ruas
FROM perjalanan p
JOIN lokasi l ON p.id_lokasi_tujuan = l.id_lokasi
JOIN rute rt ON p.id_perjalanan = rt.id_perjalanan
JOIN detail_rute dr ON rt.id_rute = dr.id_rute
JOIN ruas_jalan rj ON dr.id_ruas = rj.id_ruas
WHERE p.id_perjalanan = 1
ORDER BY rt.id_rute, dr.urutan ASC;

UPDATE
-- 3a. Memperbarui sisa jarak dan ETA pada rute terpilih (id_rute = 2) saat pengendara sedang berjalan
UPDATE rute 
SET sisa_jarak = 1500.00, 
    eta = 4 
WHERE id_rute = 2;

-- 3b. Memperbarui status perjalanan menjadi 'Selesai' setelah pengendara tiba di tujuan
UPDATE perjalanan 
SET status = 'Selesai' 
WHERE id_perjalanan = 1;

DELETE
-- 4a. Menghapus riwayat pencatatan kepadatan tertentu berdasarkan ID-nya
DELETE FROM kepadatan 
WHERE id_kepadatan = 6;

-- 4b. Menghapus rute alternatif yang tidak dipilih pada perjalanan yang sudah selesai
DELETE FROM rute 
WHERE id_perjalanan = 1 
  AND status_dipilih = FALSE;
