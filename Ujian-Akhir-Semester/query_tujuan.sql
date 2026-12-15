Persiapan: Buat Index navimdn & Data Awal
PUT https://localhost:9200/navimdn
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
Content-Type: application/json

{
  "mappings": {
    "properties": {
      "id_ruas": { "type": "integer" },
      "nama_ruas": { "type": "text" },
      "jenis_jalan": { "type": "keyword" },
      "panjang": { "type": "float" },
      "total_kendaraan": { "type": "integer" },
      "geometri": {
        "properties": {
          "koordinat_awal": { "type": "geo_point" },
          "koordinat_akhir": { "type": "geo_point" }
        }
      },
      "titik_persimpangan": { "type": "keyword" }
    }
  }
}
PUT https://localhost:9200/navimdn/_doc/1
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
Content-Type: application/json

{
  "id_ruas": 1,
  "nama_ruas": "Jl. Serayu",
  "jenis_jalan": "Protokol",
  "panjang": 5.40,
  "total_kendaraan": 350,
  "geometri": {
    "koordinat_awal": [111.52, -7.62],
    "koordinat_akhir": [111.53, -7.63]
  },
  "titik_persimpangan": ["Simpang Serayu", "Tugu Pendekar"]
}

B.1 
SELECT / SEARCH dengan Relasi & Filter
PUT https://localhost:9200/navimdn/_doc/2
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
Content-Type: application/json

{
  "id_ruas": 2,
  "nama_ruas": "Jl. Salak",
  "jenis_jalan": "Arteri",
  "panjang": 8.20,
  "total_kendaraan": 480,
  "geometri": {
    "koordinat_awal": [111.51, -7.61],
    "koordinat_akhir": [111.54, -7.64]
  },
  "titik_persimpangan": ["Simpang Salak", "Perempatan Kota"]
}
B.2 
PUT https://localhost:9200/navimdn/_doc/3?refresh=true
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
Content-Type: application/json

{
  "id_ruas": 3,
  "nama_ruas": "Jl. Asahan",
  "jenis_jalan": "Protokol",
  "panjang": 8.35,
  "total_kendaraan": 410,
  "geometri": {
    "koordinat_awal": [111.55, -7.65],
    "koordinat_akhir": [111.57, -7.67]
  },
  "titik_persimpangan": ["Simpang Asahan", "Tugu Pendekar"]
}
GET https://localhost:9200/navimdn/_doc/3
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23

B.3 
UPDATE
POST https://localhost:9200/navimdn/_update/3?refresh=true
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
Content-Type: application/json

{
  "doc": {
    "total_kendaraan": 465,
    "panjang": 8.50
  }
}
CEK UPDATE
GET https://localhost:9200/navimdn/_doc/3
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
DELETE
DELETE https://localhost:9200/navimdn/_doc/3?refresh=true
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
CEL DELETE
GET https://localhost:9200/navimdn/_doc/3
Authorization: Basic elastic:7XEOgJLc0XG1bRfcJ-23
