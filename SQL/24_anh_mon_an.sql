-- =====================================================
-- 24. BỔ SUNG MÓN THIẾU TRÊN MENU & GẮN ẢNH TỪNG MÓN
-- Chạy SAU file 23 (hoặc chạy độc lập nhiều lần đều an toàn).
-- =====================================================

ALTER TABLE menu_items     ADD COLUMN IF NOT EXISTS image VARCHAR(255);
ALTER TABLE alacarte_items ADD COLUMN IF NOT EXISTS image VARCHAR(255);

-- 1. Bổ sung các món có trên menu giấy nhưng còn thiếu trong bảng gọi lẻ
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Inari Cá Hồi Mayo', 'Sushi', 'ST04', 48000, '/static/images/dishes/inari_ca_hoi_mayo.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Inari Cá Hồi Mayo'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Inari Cá Ngừ Mayo', 'Sushi', 'ST04', 39000, '/static/images/dishes/inari_ca_ngu_mayo.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Inari Cá Ngừ Mayo'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Inari Truyền Thống', 'Sushi', 'ST04', 32000, '/static/images/dishes/inari_truyen_thong.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Inari Truyền Thống'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Inari Phomai Nướng', 'Sushi', 'ST04', 32000, '/static/images/dishes/inari_pho_mai_nuong.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Inari Phomai Nướng'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Lẩu Bò Gyusachi', 'Lẩu', 'ST05', 168000, '/static/images/dishes/lau_bo_gyusachi.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Lẩu Bò Gyusachi'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Lẩu Thịt Cừu', 'Lẩu', 'ST05', 188000, '/static/images/dishes/lau_bo_gyusachi.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Lẩu Thịt Cừu'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Pizza Gyusachi', 'Pizza', 'ST05', 89000, '/static/images/dishes/pizza_gyusachi.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Pizza Gyusachi'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Sủi Cảo Chiên', 'Món ăn thêm', 'ST05', 59000, '/static/images/dishes/sui_cao_chien.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Sủi Cảo Chiên'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Sốt Bonya củ cải', 'Topping', 'ST05', 18000, '/static/images/dishes/sot_bonya_cu_cai.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Sốt Bonya củ cải'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Hành Paro Muối', 'Topping', 'ST05', 18000, '/static/images/dishes/hanh_paro_muoi.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Hành Paro Muối'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Bắp Ngô', 'Topping', 'ST05', 18000, '/static/images/dishes/bap_ngo.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Bắp Ngô'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Bí Ngô', 'Topping', 'ST05', 18000, '/static/images/dishes/bi_ngo.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Bí Ngô'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Hành Tây Nướng', 'Topping', 'ST05', 18000, '/static/images/dishes/hanh_tay_nuong.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Hành Tây Nướng'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Khoai Lang', 'Topping', 'ST05', 18000, '/static/images/dishes/khoai_lang.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Khoai Lang'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Thanh Cua', 'Topping', 'ST05', 38000, '/static/images/dishes/thanh_cua.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Thanh Cua'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Cơm Trắng', 'Topping', 'ST05', 18000, '/static/images/dishes/com_trang.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Cơm Trắng'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Nấm Đùi Gà', 'Topping', 'ST05', 18000, '/static/images/dishes/nam_dui_ga.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Nấm Đùi Gà'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Rau Cuộn', 'Topping', 'ST05', 18000, '/static/images/dishes/rau_cuon.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Rau Cuộn'));
INSERT INTO alacarte_items (name, category, station_code, price, image)
SELECT 'Trứng', 'Topping', 'ST05', 18000, '/static/images/dishes/trung.jpg'
WHERE NOT EXISTS (SELECT 1 FROM alacarte_items WHERE LOWER(name) = LOWER('Trứng'));

-- 2. Gắn đường dẫn ảnh cho toàn bộ món buffet (menu_items) và gọi lẻ (alacarte_items)
CREATE TEMP TABLE _dish_imgs (name_lower TEXT PRIMARY KEY, img TEXT);
INSERT INTO _dish_imgs (name_lower, img) VALUES
  ('7 up', '/static/images/dishes/soda_group.jpg'),
  ('7up', '/static/images/dishes/soda_group.jpg'),
  ('aquafina', '/static/images/dishes/soda_group.jpg'),
  ('ba chỉ bò', '/static/images/dishes/ba_chi_bo_mong.jpg'),
  ('ba chỉ bò cuốn đậu bắp', '/static/images/dishes/ba_chi_bo_cuon_dau_bap.jpg'),
  ('ba chỉ bò cuộn măng tây', '/static/images/dishes/ba_chi_bo_cuon_mang_tay.jpg'),
  ('ba chỉ bò dày', '/static/images/dishes/ba_chi_bo_day.jpg'),
  ('ba chỉ bò mỏng', '/static/images/dishes/ba_chi_bo_mong.jpg'),
  ('ba chỉ bò mỏng (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('ba chỉ bò mỹ', '/static/images/dishes/ba_chi_bo_my.jpg'),
  ('ba chỉ bò mỹ (topping)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('ba chỉ bò mỹ sốt tỏi', '/static/images/dishes/ba_chi_bo_my_sot_toi.jpg'),
  ('ba chỉ bò nấm kim châm', '/static/images/dishes/ba_chi_bo_nam_kim_cham.jpg'),
  ('ba chỉ bò nấm đùi gà', '/static/images/dishes/ba_chi_bo_nam_dui_ga.jpg'),
  ('ba chỉ heo', '/static/images/dishes/ba_chi_heo.jpg'),
  ('ba chỉ heo khổ lớn', '/static/images/dishes/ba_chi_heo_kho_lon.jpg'),
  ('ba chỉ heo mỏng', '/static/images/dishes/ba_chi_heo_mong.jpg'),
  ('ba chỉ heo mỏng (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('ba chỉ heo nấm kim châm', '/static/images/dishes/ba_chi_heo_nam_kim_cham.jpg'),
  ('ba chỉ heo sốt tỏi', '/static/images/dishes/ba_chi_heo_sot_toi.jpg'),
  ('ba chỉ heo tam vị', '/static/images/dishes/ba_chi_heo_tam_vi.jpg'),
  ('ba rọi heo (topping)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('bánh nếp phô mai', '/static/images/dishes/banh_nep_pho_mai.jpg'),
  ('bánh xèo', '/static/images/dishes/banh_xeo.jpg'),
  ('bánh xèo trứng cá tuyết', '/static/images/dishes/banh_xeo_trung_ca_tuyet.jpg'),
  ('bí ngô', '/static/images/dishes/bi_ngo.jpg'),
  ('bạch tuộc', '/static/images/dishes/bach_tuoc.jpg'),
  ('bạch tuộc (topping)', '/static/images/dishes/bach_tuoc.jpg'),
  ('bạch tuộc chiên giòn', '/static/images/dishes/bach_tuoc_chien_gion.jpg'),
  ('bắp bò hoa', '/static/images/dishes/bap_bo_hoa.jpg'),
  ('bắp bò hoa (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('bắp ngô', '/static/images/dishes/bap_ngo.jpg'),
  ('bắp nướng bơ', '/static/images/dishes/bap_nuong_bo.jpg'),
  ('coca haiball', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocacola', '/static/images/dishes/soda_group.jpg'),
  ('cocktail bưởi', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail chanh', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail chanh dây', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail dưa lưới', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail haiball', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail lựu', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail nho', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail nho cam', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail việt quất', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail vải', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail xoài', '/static/images/dishes/cocktail_chanh.jpg'),
  ('cocktail đào', '/static/images/dishes/cocktail_chanh.jpg'),
  ('couple combo', '/static/images/dishes/combo_set.jpg'),
  ('cá hồi nướng giấy bạc', '/static/images/dishes/ca_hoi_nuong_giay_bac.jpg'),
  ('cá ngừ đại dương/negi', '/static/images/dishes/ca_ngu_dai_duong_negi.jpg'),
  ('cá saba nướng', '/static/images/dishes/ca_saba_nuong.jpg'),
  ('cánh gà', '/static/images/dishes/canh_ga.jpg'),
  ('cánh gà chiên', '/static/images/dishes/canh_ga_chien.jpg'),
  ('cơm chiên bò', '/static/images/dishes/com_chien_bo.jpg'),
  ('cơm chiên cá hồi', '/static/images/dishes/com_chien_ca_hoi.jpg'),
  ('cơm chiên hải sản', '/static/images/dishes/com_chien_hai_san.jpg'),
  ('cơm chiên trứng', '/static/images/dishes/com_chien_trung.jpg'),
  ('cơm lươn', '/static/images/dishes/com_luon.jpg'),
  ('cơm thịt bò xào', '/static/images/dishes/com_thit_bo_xao.jpg'),
  ('cơm thịt bằm', '/static/images/dishes/com_thit_bam.jpg'),
  ('cơm trắng', '/static/images/dishes/com_trang.jpg'),
  ('cơm trộn cá hồi', '/static/images/dishes/com_tron_ca_hoi.jpg'),
  ('cơm trộn gyusachi', '/static/images/dishes/com_tron_gyusachi.jpg'),
  ('cơm trộn rong biển', '/static/images/dishes/com_tron_rong_bien.jpg'),
  ('cơm trộn truyền thống', '/static/images/dishes/com_tron_truyen_thong.jpg'),
  ('cải thảo', '/static/images/dishes/cai_thao.jpg'),
  ('cải thảo (topping)', '/static/images/dishes/cai_thao.jpg'),
  ('cốt lết heo', '/static/images/dishes/cot_let_heo.jpg'),
  ('da cá hồi chiên', '/static/images/dishes/da_ca_hoi_chien.jpg'),
  ('da gà', '/static/images/dishes/da_ga.jpg'),
  ('da gà chiên', '/static/images/dishes/da_ga_chien.jpg'),
  ('diềm bò cao cấp', '/static/images/dishes/diem_bo_tuyet.jpg'),
  ('diềm bò tuyết', '/static/images/dishes/diem_bo_tuyet.jpg'),
  ('diềm heo', '/static/images/dishes/suon_heo.jpg'),
  ('diềm thăn bò', '/static/images/dishes/diem_than_bo.jpg'),
  ('diềm thăn đế vương', '/static/images/dishes/diem_than_de_vuong.jpg'),
  ('dưa leo tổng hợp', '/static/images/dishes/dua_leo_tong_hop.jpg'),
  ('dưa trộn', '/static/images/dishes/dua_tron.jpg'),
  ('dải sụn', '/static/images/dishes/doi_sun.jpg'),
  ('dẻ sườn bò', '/static/images/dishes/de_suon_bo.jpg'),
  ('dồi sụn', '/static/images/dishes/doi_sun.jpg'),
  ('etsu no hajime 1800ml', '/static/images/dishes/etsu_no_hajime.jpg'),
  ('etsu no hajime 300ml', '/static/images/dishes/etsu_no_hajime.jpg'),
  ('family combo', '/static/images/dishes/combo_set.jpg'),
  ('gyusachi karubi', '/static/images/dishes/gyusachi_karubi.jpg'),
  ('gyusachi karubi sốt tỏi', '/static/images/dishes/gyusachi_karubi_sot_toi.jpg'),
  ('gyusachi salad', '/static/images/dishes/gyusachi_salad.jpg'),
  ('gà chiên xù', '/static/images/dishes/ga_chien_xu.jpg'),
  ('gà rán cay', '/static/images/dishes/ga_ran_cay.jpg'),
  ('gà rán chiên xù', '/static/images/dishes/ga_chien_xu.jpg'),
  ('gà rán lắc phomai', '/static/images/dishes/ga_ran_lac_pho_mai.jpg'),
  ('gà rán lắc phô mai', '/static/images/dishes/ga_ran_lac_pho_mai.jpg'),
  ('gà rán truyền thống', '/static/images/dishes/ga_ran_truyen_thong.jpg'),
  ('gà sốt teriyaki', '/static/images/dishes/ga_sot_teriyaki.jpg'),
  ('gàu bò (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('gù bò', '/static/images/dishes/gu_bo.jpg'),
  ('gầu bò', '/static/images/dishes/gau_bo.jpg'),
  ('haiball', '/static/images/dishes/cocktail_chanh.jpg'),
  ('hakushika nama 300ml', '/static/images/dishes/hakushika_nama_300ml.jpg'),
  ('hakutsuru junmai nigori sayuri 300ml', '/static/images/dishes/hakutsuru_junmai_nigori_sayuri.jpg'),
  ('hakutsuru junmai nigori sayuri 720ml', '/static/images/dishes/hakutsuru_junmai_nigori_sayuri.jpg'),
  ('heineken beer', '/static/images/dishes/heineken_beer.jpg'),
  ('heo chiên xù', '/static/images/dishes/heo_chien_xu.jpg'),
  ('hành paro muối', '/static/images/dishes/hanh_paro_muoi.jpg'),
  ('hành tây nướng', '/static/images/dishes/hanh_tay_nuong.jpg'),
  ('há cảo chiên', '/static/images/dishes/ha_cao_chien.jpg'),
  ('iichiko (glass)', '/static/images/dishes/iichiko.jpg'),
  ('iichiko 720ml', '/static/images/dishes/iichiko.jpg'),
  ('inari cá hồi mayo', '/static/images/dishes/inari_ca_hoi_mayo.jpg'),
  ('inari cá ngừ mayo', '/static/images/dishes/inari_ca_ngu_mayo.jpg'),
  ('inari phomai nướng', '/static/images/dishes/inari_pho_mai_nuong.jpg'),
  ('inari phô mai nướng', '/static/images/dishes/inari_pho_mai_nuong.jpg'),
  ('inari truyền thống', '/static/images/dishes/inari_truyen_thong.jpg'),
  ('jisakei lemon sawa', '/static/images/dishes/cocktail_chanh.jpg'),
  ('junmai kongorikishi', '/static/images/dishes/junmai_kongorikishi.jpg'),
  ('kem/dưa hấu', '/static/images/dishes/kem_dua_hau.jpg'),
  ('khoai lang', '/static/images/dishes/khoai_lang.jpg'),
  ('khoai lang chiên', '/static/images/dishes/khoai_lang_chien.jpg'),
  ('khoai lang kén', '/static/images/dishes/khoai_lang_ken.jpg'),
  ('khoai lang lắc phomai', '/static/images/dishes/khoai_lang_lac_pho_mai.jpg'),
  ('khoai lang lắc phô mai', '/static/images/dishes/khoai_lang_lac_pho_mai.jpg'),
  ('khoai tây chiên', '/static/images/dishes/khoai_tay_chien.jpg'),
  ('khoai tây lắc phomai', '/static/images/dishes/khoai_tay_lac_pho_mai.jpg'),
  ('khoai tây lắc phô mai', '/static/images/dishes/khoai_tay_lac_pho_mai.jpg'),
  ('kim chi cải thảo', '/static/images/dishes/kim_chi_cai_thao.jpg'),
  ('kim chi củ cải', '/static/images/dishes/kim_chi_cai_thao.jpg'),
  ('kim chi dưa leo', '/static/images/dishes/kim_chi_dua_leo.jpg'),
  ('kinmiya shochu (glass)', '/static/images/dishes/kinmiya_shochu.jpg'),
  ('kinmiya shochu 720ml', '/static/images/dishes/kinmiya_shochu.jpg'),
  ('kinryu no mai junkinpakuiri (gold) 1800ml', '/static/images/dishes/kinryu_no_mai_gold.jpg'),
  ('kubota junmai ginjo 720ml', '/static/images/dishes/kubota_junmai_ginjo_720ml.jpg'),
  ('kubota senju 300ml', '/static/images/dishes/kubota_senju_300ml.jpg'),
  ('kubota senju 720ml', '/static/images/dishes/kubota_senju_720ml.jpg'),
  ('kuro kirishima (glass)', '/static/images/dishes/kuro_kirishima.jpg'),
  ('kuro kirishima 1800ml', '/static/images/dishes/kuro_kirishima.jpg'),
  ('kuro kirishima imo 900ml', '/static/images/dishes/kuro_kirishima_imo_900ml.jpg'),
  ('lá rong biển', '/static/images/dishes/la_rong_bien.jpg'),
  ('lòng bò béo nướng giấy bạc', '/static/images/dishes/long_bo_beo_nuong_giay_bac.jpg'),
  ('lòng mỡ bò', '/static/images/dishes/long_mo_bo.jpg'),
  ('lõi vai bò', '/static/images/dishes/loi_vai_bo.jpg'),
  ('lườn cá hồi (topping)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('lưỡi bò', '/static/images/dishes/luoi_bo.jpg'),
  ('lưỡi bò hoa', '/static/images/dishes/luoi_bo_hoa.jpg'),
  ('lưỡi bò tare', '/static/images/dishes/luoi_bo_tare.jpg'),
  ('lưỡi heo', '/static/images/dishes/luoi_heo.jpg'),
  ('lạp xưởng nướng', '/static/images/dishes/lap_xuong_nuong.jpg'),
  ('lẩu bò gyusachi', '/static/images/dishes/lau_bo_gyusachi.jpg'),
  ('lẩu hải sản', '/static/images/dishes/lau_hai_san.jpg'),
  ('lẩu hải sản & thịt thập cẩm', '/static/images/dishes/lau_hai_san_va_thit_thap_cam.jpg'),
  ('lẩu hải sản và thịt tổng hợp', '/static/images/dishes/lau_hai_san_va_thit_thap_cam.jpg'),
  ('lẩu lòng bò (lớn)', '/static/images/dishes/lau_long_bo.jpg'),
  ('lẩu lòng bò (nhỏ)', '/static/images/dishes/lau_long_bo.jpg'),
  ('lẩu lòng bò (trung)', '/static/images/dishes/lau_long_bo.jpg'),
  ('lẩu thịt cừu', '/static/images/dishes/lau_bo_gyusachi.jpg'),
  ('lẩu thịt thập cẩm', '/static/images/dishes/lau_thit_thap_cam.jpg'),
  ('makkoli', '/static/images/dishes/makkoli.jpg'),
  ('mì cá hồi sốt kem', '/static/images/dishes/mi_ca_hoi_sot_kem.jpg'),
  ('mì lạnh', '/static/images/dishes/mi_lanh.jpg'),
  ('mì lạnh kim chi', '/static/images/dishes/mi_lanh_kim_chi.jpg'),
  ('mì nhật', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì nhật (topping)', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì tôm', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì tôm (topping)', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì udon', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì udon (topping)', '/static/images/dishes/mi_lau_topping.jpg'),
  ('mì udon kimchi', '/static/images/dishes/mi_udon_kimchi.jpg'),
  ('mì udon miso', '/static/images/dishes/mi_udon_miso.jpg'),
  ('mì udon sốt kem', '/static/images/dishes/mi_udon_sot_kem.jpg'),
  ('mì udon thịt xông khói sốt kem', '/static/images/dishes/mi_udon_thit_xong_khoi_sot_kem.jpg'),
  ('mì udon trứng cá tuyết', '/static/images/dishes/mi_udon_trung_ca_tuyet.jpg'),
  ('mì udon xào bò', '/static/images/dishes/mi_udon_xao_bo.jpg'),
  ('mì udon xào hải sản', '/static/images/dishes/mi_udon_xao_hai_san.jpg'),
  ('mì udon xào kim chi', '/static/images/dishes/mi_udon_xao_kim_chi.jpg'),
  ('mì xào bò', '/static/images/dishes/mi_xao_bo.jpg'),
  ('mì xào hải sản', '/static/images/dishes/mi_xao_hai_san.jpg'),
  ('mực', '/static/images/dishes/muc.jpg'),
  ('mực (topping)', '/static/images/dishes/muc.jpg'),
  ('mực chiên xù', '/static/images/dishes/muc_chien_xu.jpg'),
  ('nghêu (topping)', '/static/images/dishes/nam_tong_hop_lau.jpg'),
  ('nigiri bò', '/static/images/dishes/nigiri_bo.jpg'),
  ('nigiri bơ cá hồi', '/static/images/dishes/nigiri_bo_ca_hoi.jpg'),
  ('nigiri bạch tuộc', '/static/images/dishes/nigiri_bach_tuoc.jpg'),
  ('nigiri cá hồi', '/static/images/dishes/nigiri_ca_hoi.jpg'),
  ('nigiri cá hồi mayo', '/static/images/dishes/nigiri_ca_hoi_mayo.jpg'),
  ('nigiri cá hồi nướng', '/static/images/dishes/nigiri_ca_hoi_nuong.jpg'),
  ('nigiri cá hồi nướng trứng tôm', '/static/images/dishes/nigiri_ca_hoi_nuong_trung_tom.jpg'),
  ('nigiri cá ngừ', '/static/images/dishes/nigiri_ca_ngu.jpg'),
  ('nigiri cá ngừ nướng', '/static/images/dishes/nigiri_ca_ngu_nuong.jpg'),
  ('nigiri cá trích', '/static/images/dishes/nigiri_ca_trich.jpg'),
  ('nigiri lươn', '/static/images/dishes/nigiri_luon.jpg'),
  ('nigiri thanh cua', '/static/images/dishes/nigiri_thanh_cua.jpg'),
  ('nigiri trứng', '/static/images/dishes/nigiri_trung.jpg'),
  ('nigiri tôm', '/static/images/dishes/nigiri_tom.jpg'),
  ('nước cam', '/static/images/dishes/nuoc_ep_dua_hau.jpg'),
  ('nước cam vắt', '/static/images/dishes/nuoc_ep_dua_hau.jpg'),
  ('nước táo', '/static/images/dishes/nuoc_ep_dua_hau.jpg'),
  ('nước ép dưa hấu', '/static/images/dishes/nuoc_ep_dua_hau.jpg'),
  ('nạc cổ bò', '/static/images/dishes/nac_co_bo.jpg'),
  ('nạc lưng bò', '/static/images/dishes/nac_lung_bo.jpg'),
  ('nạc vai', '/static/images/dishes/nac_vai.jpg'),
  ('nạc vai bò cao cấp', '/static/images/dishes/nac_vai_bo_cao_cap.jpg'),
  ('nạc vai bò mỏng (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('nấm kim châm', '/static/images/dishes/nam_kim_cham.jpg'),
  ('nấm tổng hợp (topping)', '/static/images/dishes/nam_tong_hop_lau.jpg'),
  ('nấm đùi gà', '/static/images/dishes/nam_dui_ga.jpg'),
  ('nầm heo', '/static/images/dishes/nam_heo.jpg'),
  ('nầm heo sốt tỏi', '/static/images/dishes/nam_heo_sot_toi.jpg'),
  ('nọng heo', '/static/images/dishes/nong_heo.jpg'),
  ('nọng heo sốt tỏi', '/static/images/dishes/nong_heo_sot_toi.jpg'),
  ('owari otokoyama 160ml', '/static/images/dishes/owari_otokoyama_160ml.jpg'),
  ('pepsi', '/static/images/dishes/soda_group.jpg'),
  ('pepsi lemon', '/static/images/dishes/soda_group.jpg'),
  ('pho mai viên', '/static/images/dishes/pho_mai_que.jpg'),
  ('phomai nướng giấy bạc', '/static/images/dishes/pho_mai_nuong_giay_bac.jpg'),
  ('phomai que', '/static/images/dishes/pho_mai_que.jpg'),
  ('phô mai nướng giấy bạc', '/static/images/dishes/pho_mai_nuong_giay_bac.jpg'),
  ('phô mai que', '/static/images/dishes/pho_mai_que.jpg'),
  ('phô mai viên', '/static/images/dishes/pho_mai_que.jpg'),
  ('pizza gyusachi', '/static/images/dishes/pizza_gyusachi.jpg'),
  ('pizza ngô', '/static/images/dishes/pizza_ngo.jpg'),
  ('pizza phomai', '/static/images/dishes/pizza_pho_mai.jpg'),
  ('pizza phô mai', '/static/images/dishes/pizza_pho_mai.jpg'),
  ('premium combo', '/static/images/dishes/combo_set.jpg'),
  ('rau cuốn', '/static/images/dishes/rau_cuon.jpg'),
  ('rau cuộn', '/static/images/dishes/rau_cuon.jpg'),
  ('rong biển trộn mè', '/static/images/dishes/rong_bien_tron_me.jpg'),
  ('rượu nho & cam', '/static/images/dishes/cocktail_chanh.jpg'),
  ('salad cua', '/static/images/dishes/salad_thanh_cua.jpg'),
  ('salad cá hồi', '/static/images/dishes/salad_ca_hoi.jpg'),
  ('salad da cá hồi chiên', '/static/images/dishes/salad_da_ca_hoi_chien.jpg'),
  ('salad gà', '/static/images/dishes/salad_ga.jpg'),
  ('salad hành', '/static/images/dishes/salad_hanh.jpg'),
  ('salad hải sản', '/static/images/dishes/salad_hai_san.jpg'),
  ('salad mỳ nhật', '/static/images/dishes/salad_my_nhat.jpg'),
  ('salad rong biển', '/static/images/dishes/salad_rong_bien.jpg'),
  ('salad thanh cua', '/static/images/dishes/salad_thanh_cua.jpg'),
  ('salad thịt xông khói', '/static/images/dishes/salad_thit_xong_khoi.jpg'),
  ('salad truyền thống', '/static/images/dishes/salad_truyen_thong.jpg'),
  ('sapporo', '/static/images/dishes/sapporo.jpg'),
  ('sashimi bạch tuộc', '/static/images/dishes/sashimi_bach_tuoc.jpg'),
  ('sashimi cá hồi', '/static/images/dishes/sashimi_ca_hoi.jpg'),
  ('sashimi cá kiếm', '/static/images/dishes/sashimi_ca_kiem.jpg'),
  ('sashimi cá kiếm khè lửa', '/static/images/dishes/sashimi_ca_kiem_khe_lua.jpg'),
  ('sashimi cá ngừ', '/static/images/dishes/sashimi_ca_ngu.jpg'),
  ('sashimi cá trích', '/static/images/dishes/sashimi_ca_trich.jpg'),
  ('sashimi tổng hợp', '/static/images/dishes/sashimi_tong_hop.jpg'),
  ('sawanotsuru deluxe 720ml', '/static/images/dishes/sawanotsuru_deluxe_720ml.jpg'),
  ('set thịt tổng hợp 1', '/static/images/dishes/set_thit_tong_hop_1.jpg'),
  ('set thịt tổng hợp 2', '/static/images/dishes/set_thit_tong_hop_2.jpg'),
  ('set thịt tổng hợp 3', '/static/images/dishes/set_thit_tong_hop_3.jpg'),
  ('set thịt tổng hợp 5 loại', '/static/images/dishes/set_thit_tong_hop_5_loai.jpg'),
  ('soda', '/static/images/dishes/soda_group.jpg'),
  ('soda bưởi', '/static/images/dishes/soda_group.jpg'),
  ('soda chanh', '/static/images/dishes/soda_group.jpg'),
  ('soda chanh dây', '/static/images/dishes/soda_group.jpg'),
  ('soda dưa lưới', '/static/images/dishes/soda_group.jpg'),
  ('soda không đường', '/static/images/dishes/soda_group.jpg'),
  ('soda lựu', '/static/images/dishes/soda_group.jpg'),
  ('soda nho', '/static/images/dishes/soda_group.jpg'),
  ('soda sipha', '/static/images/dishes/soda_group.jpg'),
  ('soda việt quất', '/static/images/dishes/soda_group.jpg'),
  ('soda vải', '/static/images/dishes/soda_group.jpg'),
  ('soda xoài', '/static/images/dishes/soda_group.jpg'),
  ('soda đào', '/static/images/dishes/soda_group.jpg'),
  ('soju', '/static/images/dishes/soju.jpg'),
  ('soup cay', '/static/images/dishes/soup_cay.jpg'),
  ('soup miso', '/static/images/dishes/soup_miso.jpg'),
  ('soup rong biển', '/static/images/dishes/soup_rong_bien.jpg'),
  ('soup trứng', '/static/images/dishes/soup_trung.jpg'),
  ('sprite', '/static/images/dishes/soda_group.jpg'),
  ('sushi chiên', '/static/images/dishes/sushi_chien.jpg'),
  ('sushi cá hồi', '/static/images/dishes/sushi_ca_hoi.jpg'),
  ('sushi cá hồi nướng', '/static/images/dishes/sushi_ca_hoi_nuong.jpg'),
  ('sushi cá hồi nướng phomai', '/static/images/dishes/sushi_ca_hoi_nuong_pho_mai.jpg'),
  ('sushi cá hồi nướng phô mai', '/static/images/dishes/sushi_ca_hoi_nuong_pho_mai.jpg'),
  ('sushi cá ngừ', '/static/images/dishes/nigiri_ca_ngu.jpg'),
  ('sushi lươn', '/static/images/dishes/sushi_luon.jpg'),
  ('sushi thanh cua', '/static/images/dishes/nigiri_thanh_cua.jpg'),
  ('sushi truyền thống', '/static/images/dishes/sushi_truyen_thong.jpg'),
  ('sushi trứng', '/static/images/dishes/nigiri_trung.jpg'),
  ('sushi trứng tôm', '/static/images/dishes/sushi_trung_tom.jpg'),
  ('sò điệp nướng giấy bạc', '/static/images/dishes/so_diep_nuong_giay_bac.jpg'),
  ('sườn bò', '/static/images/dishes/suon_bo.jpg'),
  ('sườn bò không xương', '/static/images/dishes/suon_bo_khong_xuong.jpg'),
  ('sườn heo', '/static/images/dishes/suon_heo.jpg'),
  ('sốt bonya củ cải', '/static/images/dishes/sot_bonya_cu_cai.jpg'),
  ('sụn gà chiên', '/static/images/dishes/sun_ga_chien.jpg'),
  ('sủi cảo chiên', '/static/images/dishes/sui_cao_chien.jpg'),
  ('takoyaki', '/static/images/dishes/takoyaki.jpg'),
  ('thanh cua', '/static/images/dishes/thanh_cua.jpg'),
  ('thăn heo', '/static/images/dishes/than_heo.jpg'),
  ('thăn heo sốt tỏi', '/static/images/dishes/than_heo_sot_toi.jpg'),
  ('thăn ngoại bò', '/static/images/dishes/than_ngoai_bo.jpg'),
  ('thịt cổ gà sốt miso', '/static/images/dishes/thit_co_ga_sot_miso.jpg'),
  ('thịt cổ gà sốt momi', '/static/images/dishes/thit_co_ga_sot_miso.jpg'),
  ('thịt cổ gà sốt muối', '/static/images/dishes/thit_co_ga_sot_miso.jpg'),
  ('thịt cừu mỏng (lẩu)', '/static/images/dishes/thit_nhung_lau.jpg'),
  ('thịt gà', '/static/images/dishes/thit_ga.jpg'),
  ('thịt gà seseri', '/static/images/dishes/thit_ga_seseri.jpg'),
  ('thịt heo xiên', '/static/images/dishes/thit_heo_xien.jpg'),
  ('thịt xào gừng', '/static/images/dishes/thit_xao_gung.jpg'),
  ('tiger beer', '/static/images/dishes/tiger_beer.jpg'),
  ('tokusen gyusachi karubi', '/static/images/dishes/tokusen_gyusachi_karubi.jpg'),
  ('tokyu wagyu', '/static/images/dishes/tokyu_wagyu.jpg'),
  ('trà chanh sả', '/static/images/dishes/tra_dao.jpg'),
  ('trà gừng', '/static/images/dishes/tra_dao.jpg'),
  ('trà gừng nha đam', '/static/images/dishes/tra_dao.jpg'),
  ('trà lipton', '/static/images/dishes/tra_dao.jpg'),
  ('trà nhài', '/static/images/dishes/tra_dao.jpg'),
  ('trà olong', '/static/images/dishes/tra_dao.jpg'),
  ('trà vải hoa hồng', '/static/images/dishes/tra_dao.jpg'),
  ('trà đào', '/static/images/dishes/tra_dao.jpg'),
  ('trứng', '/static/images/dishes/trung.jpg'),
  ('trứng cá trứng', '/static/images/dishes/trung_ca_trung.jpg'),
  ('trứng cút ngâm', '/static/images/dishes/trung_cut_ngam.jpg'),
  ('tôm', '/static/images/dishes/tom.jpg'),
  ('tôm (topping)', '/static/images/dishes/tom.jpg'),
  ('tôm chiên mayo', '/static/images/dishes/tom_chien_mayo.jpg'),
  ('tôm chiên xù', '/static/images/dishes/tom_chien_xu.jpg'),
  ('tỏi nướng giấy bạc', '/static/images/dishes/toi_nuong_giay_bac.jpg'),
  ('ume shyu (mơ)', '/static/images/dishes/ume_shyu_choya.jpg'),
  ('ume shyu choya (glass)', '/static/images/dishes/ume_shyu_choya.jpg'),
  ('ume shyu choya 720ml', '/static/images/dishes/ume_shyu_choya.jpg'),
  ('ume shyu cocktail', '/static/images/dishes/ume_shyu_choya.jpg'),
  ('xúc xích', '/static/images/dishes/xuc_xich.jpg'),
  ('đậu bắp', '/static/images/dishes/dau_bap.jpg'),
  ('đậu hũ (topping)', '/static/images/dishes/dau_khuon.jpg'),
  ('đậu khuôn', '/static/images/dishes/dau_khuon.jpg'),
  ('đậu nành nhật', '/static/images/dishes/dau_nanh_nhat.jpg'),
  ('đậu phộng rang muối', '/static/images/dishes/dau_phong_rang_muoi.jpg');

UPDATE menu_items m
SET image = d.img
FROM _dish_imgs d
WHERE LOWER(m.name) = d.name_lower;

UPDATE alacarte_items a
SET image = d.img
FROM _dish_imgs d
WHERE LOWER(a.name) = d.name_lower;

DROP TABLE _dish_imgs;

-- Kiểm tra: số món đã có ảnh
SELECT
  (SELECT COUNT(*) FROM menu_items WHERE image IS NOT NULL)     AS buffet_co_anh,
  (SELECT COUNT(*) FROM menu_items)                             AS tong_buffet,
  (SELECT COUNT(*) FROM alacarte_items WHERE image IS NOT NULL) AS alacarte_co_anh,
  (SELECT COUNT(*) FROM alacarte_items)                         AS tong_alacarte;
