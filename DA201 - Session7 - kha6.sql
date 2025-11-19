create database nhat_ky_nguoi_dung;
use nhat_ky_nguoi_dung;
create table nhat_ky_nguoi_dung(
id_nhat_ky INT PRIMARY KEY,
id_nguoi_dung INT,
id_bai_viet INT,
chuyen_muc VARCHAR(100),
thoi_gian_doc_giay INT,
ngay_ghi_nhat_ky DATE
);
SELECT 
    id_nguoi_dung,
    SUM(thoi_gian_doc_giay) AS tong_thoi_gian_doc
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;
SELECT 
    chuyen_muc,
    COUNT(*) AS so_luot_doc
FROM nhat_ky_nguoi_dung
GROUP BY chuyen_muc;
SELECT 
    id_bai_viet
FROM nhat_ky_nguoi_dung
GROUP BY id_bai_viet
HAVING COUNT(DISTINCT id_nguoi_dung) > 1;
SELECT 
    id_nguoi_dung,
    AVG(thoi_gian_doc_giay) AS thoi_gian_trung_binh
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
HAVING AVG(thoi_gian_doc_giay) > 350;
