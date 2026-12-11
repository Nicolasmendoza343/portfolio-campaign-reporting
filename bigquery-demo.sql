-- Campaign Reporting QA | Synthetic USD data | Run as one GoogleSQL script.
CREATE TEMP TABLE raw_campaigns (report_date DATE, platform STRING, campaign_id STRING, impressions INT64, clicks INT64, conversions INT64, spend_cents INT64, revenue_cents INT64, loaded_at TIMESTAMP, load_id INT64);
INSERT INTO raw_campaigns VALUES
  (DATE '2026-11-01', 'Google Ads', 'CAM-01', 3400, 91, 4, 6500, 16400, TIMESTAMP '2026-11-01 23:45:00', 1),
  (DATE '2026-11-01', 'Google Ads', 'CAM-02', 3660, 100, 4, 6885, 16400, TIMESTAMP '2026-11-01 23:45:00', 3),
  (DATE '2026-11-01', 'Meta Ads', 'CAM-01', 3960, 111, 7, 7400, 25060, TIMESTAMP '2026-11-01 23:45:00', 5),
  (DATE '2026-11-01', 'Meta Ads', 'CAM-02', 4220, 120, 7, 7785, 25060, TIMESTAMP '2026-11-01 23:45:00', 7),
  (DATE '2026-11-01', 'TikTok Ads', 'CAM-01', 4520, 131, 10, 8300, 30600, TIMESTAMP '2026-11-01 23:45:00', 9),
  (DATE '2026-11-01', 'TikTok Ads', 'CAM-02', 4780, 140, 10, 8685, 30600, TIMESTAMP '2026-11-01 23:45:00', 11),
  (DATE '2026-11-02', 'Google Ads', 'CAM-01', 3810, 98, 5, 7720, 20500, TIMESTAMP '2026-11-02 23:45:00', 13),
  (DATE '2026-11-02', 'Google Ads', 'CAM-02', 4070, 107, 5, 8105, 20500, TIMESTAMP '2026-11-02 23:45:00', 15),
  (DATE '2026-11-02', 'Meta Ads', 'CAM-01', 4370, 118, 8, 8620, 28640, TIMESTAMP '2026-11-02 23:45:00', 17),
  (DATE '2026-11-02', 'Meta Ads', 'CAM-02', 4630, 127, 8, 9005, 28640, TIMESTAMP '2026-11-02 23:45:00', 19),
  (DATE '2026-11-02', 'TikTok Ads', 'CAM-01', 4930, 138, 11, 9520, 33660, TIMESTAMP '2026-11-02 23:45:00', 21),
  (DATE '2026-11-02', 'TikTok Ads', 'CAM-02', 5190, 147, 11, 9905, 33660, TIMESTAMP '2026-11-02 23:45:00', 23),
  (DATE '2026-11-03', 'Google Ads', 'CAM-01', 4220, 105, 6, 8940, 24600, TIMESTAMP '2026-11-03 23:45:00', 25),
  (DATE '2026-11-03', 'Google Ads', 'CAM-01', 4220, 105, 6, 8940, 24600, TIMESTAMP '2026-11-03 23:50:00', 26),
  (DATE '2026-11-03', 'Google Ads', 'CAM-02', 4480, 114, 6, 9325, 24600, TIMESTAMP '2026-11-03 23:45:00', 27),
  (DATE '2026-11-03', 'Meta Ads', 'CAM-01', 4780, 125, 9, 9840, 32220, TIMESTAMP '2026-11-03 23:45:00', 29),
  (DATE '2026-11-03', 'Meta Ads', 'CAM-02', 5040, 134, 9, 10225, 32220, TIMESTAMP '2026-11-03 23:45:00', 31),
  (DATE '2026-11-03', 'TikTok Ads', 'CAM-01', 5340, 145, 12, 10740, 36720, TIMESTAMP '2026-11-03 23:45:00', 33),
  (DATE '2026-11-03', 'TikTok Ads', 'CAM-02', 5600, 154, 12, 11125, 36720, TIMESTAMP '2026-11-03 23:45:00', 35),
  (DATE '2026-11-04', 'Google Ads', 'CAM-01', 4090, 112, 7, 10160, 28700, TIMESTAMP '2026-11-04 23:45:00', 37),
  (DATE '2026-11-04', 'Google Ads', 'CAM-02', 4350, 121, 7, 10545, 28700, TIMESTAMP '2026-11-04 23:45:00', 39),
  (DATE '2026-11-04', 'Meta Ads', 'CAM-01', 4650, 132, 10, 11060, 35800, TIMESTAMP '2026-11-04 23:45:00', 41),
  (DATE '2026-11-04', 'Meta Ads', 'CAM-02', 4910, 141, 10, 11445, 35800, TIMESTAMP '2026-11-04 23:45:00', 43),
  (DATE '2026-11-04', 'TikTok Ads', 'CAM-01', 5210, 152, 13, 11960, 39780, TIMESTAMP '2026-11-04 23:45:00', 45),
  (DATE '2026-11-04', 'TikTok Ads', 'CAM-02', 5470, 161, 13, 12345, 39780, TIMESTAMP '2026-11-04 23:45:00', 47),
  (DATE '2026-11-05', 'Google Ads', 'CAM-01', 4500, 119, 8, 7980, 32800, TIMESTAMP '2026-11-05 23:45:00', 49),
  (DATE '2026-11-05', 'Google Ads', 'CAM-02', 4760, 128, 7, 7165, 32800, TIMESTAMP '2026-11-05 23:45:00', 51),
  (DATE '2026-11-05', 'Google Ads', 'CAM-02', 4760, 128, 8, 8365, 32800, TIMESTAMP '2026-11-05 23:50:00', 52),
  (DATE '2026-11-05', 'Meta Ads', 'CAM-01', 5060, 139, 11, 8880, 39380, TIMESTAMP '2026-11-05 23:45:00', 53),
  (DATE '2026-11-05', 'Meta Ads', 'CAM-02', 5320, 148, 11, 9265, 39380, TIMESTAMP '2026-11-05 23:45:00', 55),
  (DATE '2026-11-05', 'TikTok Ads', 'CAM-01', 5620, 159, 14, 9780, 42840, TIMESTAMP '2026-11-05 23:45:00', 57),
  (DATE '2026-11-05', 'TikTok Ads', 'CAM-02', 5880, 168, 14, 10165, 42840, TIMESTAMP '2026-11-05 23:45:00', 59),
  (DATE '2026-11-06', 'Google Ads', 'CAM-01', 4910, 126, 9, 9200, 36900, TIMESTAMP '2026-11-06 23:45:00', 61),
  (DATE '2026-11-06', 'Google Ads', 'CAM-02', 5170, 135, 9, 9585, 36900, TIMESTAMP '2026-11-06 23:45:00', 63),
  (DATE '2026-11-06', 'Meta Ads', 'CAM-01', 5470, 146, 12, 10100, 42960, TIMESTAMP '2026-11-06 23:45:00', 65),
  (DATE '2026-11-06', 'Meta Ads', 'CAM-02', 5730, 155, 12, 10485, 42960, TIMESTAMP '2026-11-06 23:45:00', 67),
  (DATE '2026-11-06', 'TikTok Ads', 'CAM-01', 6030, 166, 15, 11000, 45900, TIMESTAMP '2026-11-06 23:45:00', 69),
  (DATE '2026-11-06', 'TikTok Ads', 'CAM-02', 6290, 175, 15, 11385, 45900, TIMESTAMP '2026-11-06 23:45:00', 71),
  (DATE '2026-11-07', 'Google Ads', 'CAM-01', 4780, 133, 10, 10420, 41000, TIMESTAMP '2026-11-07 23:45:00', 73),
  (DATE '2026-11-07', 'Google Ads', 'CAM-02', 5040, 142, 10, 10805, 41000, TIMESTAMP '2026-11-07 23:45:00', 75),
  (DATE '2026-11-07', 'Meta Ads', 'CAM-01', 5340, 153, 13, 11320, 46540, TIMESTAMP '2026-11-07 23:45:00', 77),
  (DATE '2026-11-07', 'Meta Ads', 'CAM-02', 5600, 162, 13, 11705, 46540, TIMESTAMP '2026-11-07 23:45:00', 79),
  (DATE '2026-11-07', 'TikTok Ads', 'CAM-01', 5900, 173, 8, 12220, 24480, TIMESTAMP '2026-11-07 23:45:00', 81),
  (DATE '2026-11-07', 'TikTok Ads', 'CAM-02', 6160, 182, 8, 12605, 24480, TIMESTAMP '2026-11-07 23:45:00', 83),
  (DATE '2026-11-08', 'Google Ads', 'CAM-01', 5190, 140, 11, 11640, 45100, TIMESTAMP '2026-11-08 23:45:00', 85),
  (DATE '2026-11-08', 'Google Ads', 'CAM-02', 5450, 149, 11, 12025, 45100, TIMESTAMP '2026-11-08 23:45:00', 87),
  (DATE '2026-11-08', 'Meta Ads', 'CAM-01', 5750, 160, 6, 12540, 21480, TIMESTAMP '2026-11-08 23:45:00', 89),
  (DATE '2026-11-08', 'Meta Ads', 'CAM-01', 5750, 160, 6, 12540, 21480, TIMESTAMP '2026-11-08 23:50:00', 90),
  (DATE '2026-11-08', 'Meta Ads', 'CAM-02', 6010, 169, 6, 12925, 21480, TIMESTAMP '2026-11-08 23:45:00', 91),
  (DATE '2026-11-08', 'TikTok Ads', 'CAM-01', 6310, 180, 9, 13440, 27540, TIMESTAMP '2026-11-08 23:45:00', 93),
  (DATE '2026-11-08', 'TikTok Ads', 'CAM-02', 6570, 189, 9, 13825, 27540, TIMESTAMP '2026-11-08 23:45:00', 95),
  (DATE '2026-11-09', 'Google Ads', 'CAM-01', 5600, 147, 4, 9460, 16400, TIMESTAMP '2026-11-09 23:45:00', 97),
  (DATE '2026-11-09', 'Google Ads', 'CAM-02', 5860, 156, 4, 9845, 16400, TIMESTAMP '2026-11-09 23:45:00', 99),
  (DATE '2026-11-09', 'Meta Ads', 'CAM-01', 6160, 167, 7, 10360, 25060, TIMESTAMP '2026-11-09 23:45:00', 101),
  (DATE '2026-11-09', 'Meta Ads', 'CAM-02', 6420, 176, 7, 10745, 25060, TIMESTAMP '2026-11-09 23:45:00', 103),
  (DATE '2026-11-09', 'TikTok Ads', 'CAM-01', 6720, 187, 10, 11260, 30600, TIMESTAMP '2026-11-09 23:45:00', 105),
  (DATE '2026-11-09', 'TikTok Ads', 'CAM-02', 6980, 196, 10, 11645, 30600, TIMESTAMP '2026-11-09 23:45:00', 107),
  (DATE '2026-11-10', 'Google Ads', 'CAM-01', 5470, 154, 5, 10680, 20500, TIMESTAMP '2026-11-10 23:45:00', 109),
  (DATE '2026-11-10', 'Google Ads', 'CAM-02', 5730, 163, 5, 11065, 20500, TIMESTAMP '2026-11-10 23:45:00', 111),
  (DATE '2026-11-10', 'Meta Ads', 'CAM-01', 6030, 174, 8, 11580, 28640, TIMESTAMP '2026-11-10 23:45:00', 113),
  (DATE '2026-11-10', 'Meta Ads', 'CAM-02', 6290, 183, 8, 11965, 28640, TIMESTAMP '2026-11-10 23:45:00', 115),
  (DATE '2026-11-10', 'TikTok Ads', 'CAM-01', 6590, 194, 11, 12480, 33660, TIMESTAMP '2026-11-10 23:45:00', 117),
  (DATE '2026-11-10', 'TikTok Ads', 'CAM-02', 6850, 203, 10, 11665, 33660, TIMESTAMP '2026-11-10 23:45:00', 119),
  (DATE '2026-11-10', 'TikTok Ads', 'CAM-02', 6850, 203, 11, 12865, 33660, TIMESTAMP '2026-11-10 23:50:00', 120),
  (DATE '2026-11-11', 'Google Ads', 'CAM-01', 5880, 161, 6, 11900, 24600, TIMESTAMP '2026-11-11 23:45:00', 121),
  (DATE '2026-11-11', 'Google Ads', 'CAM-02', 6140, 170, 6, 12285, 24600, TIMESTAMP '2026-11-11 23:45:00', 123),
  (DATE '2026-11-11', 'Meta Ads', 'CAM-01', 6440, 181, 9, 12800, 32220, TIMESTAMP '2026-11-11 23:45:00', 125),
  (DATE '2026-11-11', 'Meta Ads', 'CAM-02', 6700, 190, 9, 13185, 32220, TIMESTAMP '2026-11-11 23:45:00', 127),
  (DATE '2026-11-11', 'TikTok Ads', 'CAM-01', 7000, 201, 12, 13700, 36720, TIMESTAMP '2026-11-11 23:45:00', 129),
  (DATE '2026-11-11', 'TikTok Ads', 'CAM-02', 7260, 210, 12, 14085, 36720, TIMESTAMP '2026-11-11 23:45:00', 131),
  (DATE '2026-11-12', 'Google Ads', 'CAM-01', 6290, 168, 7, 13120, 28700, TIMESTAMP '2026-11-12 23:45:00', 133),
  (DATE '2026-11-12', 'Google Ads', 'CAM-02', 6550, 177, 7, 13505, 28700, TIMESTAMP '2026-11-12 23:45:00', 135),
  (DATE '2026-11-12', 'Meta Ads', 'CAM-01', 6850, 188, 10, 14020, 35800, TIMESTAMP '2026-11-12 23:45:00', 137),
  (DATE '2026-11-12', 'Meta Ads', 'CAM-02', 7110, 197, 10, 14405, 35800, TIMESTAMP '2026-11-12 23:45:00', 139),
  (DATE '2026-11-12', 'TikTok Ads', 'CAM-01', 7410, 208, 13, 14920, 39780, TIMESTAMP '2026-11-12 23:45:00', 141),
  (DATE '2026-11-12', 'TikTok Ads', 'CAM-01', 7410, 208, 13, 14920, 39780, TIMESTAMP '2026-11-12 23:50:00', 142),
  (DATE '2026-11-12', 'TikTok Ads', 'CAM-02', 7670, 217, 13, 15305, 39780, TIMESTAMP '2026-11-12 23:45:00', 143),
  (DATE '2026-11-13', 'Google Ads', 'CAM-01', 6160, 175, 8, 10940, 32800, TIMESTAMP '2026-11-13 23:45:00', 145),
  (DATE '2026-11-13', 'Google Ads', 'CAM-02', 6420, 184, 8, 11325, 32800, TIMESTAMP '2026-11-13 23:45:00', 147),
  (DATE '2026-11-13', 'Meta Ads', 'CAM-01', 6720, 195, 11, 11840, 39380, TIMESTAMP '2026-11-13 23:45:00', 149),
  (DATE '2026-11-13', 'Meta Ads', 'CAM-02', 6980, 204, 11, 12225, 39380, TIMESTAMP '2026-11-13 23:45:00', 151),
  (DATE '2026-11-13', 'TikTok Ads', 'CAM-01', 7280, 215, 14, 12740, 42840, TIMESTAMP '2026-11-13 23:45:00', 153),
  (DATE '2026-11-13', 'TikTok Ads', 'CAM-02', 7540, 224, 14, 13125, 42840, TIMESTAMP '2026-11-13 23:45:00', 155),
  (DATE '2026-11-14', 'Google Ads', 'CAM-01', 6570, 182, 9, 12160, 36900, TIMESTAMP '2026-11-14 23:45:00', 157),
  (DATE '2026-11-14', 'Google Ads', 'CAM-02', 6830, 191, 9, 12545, 36900, TIMESTAMP '2026-11-14 23:45:00', 159),
  (DATE '2026-11-14', 'Meta Ads', 'CAM-01', 7130, 202, 12, 13060, 42960, TIMESTAMP '2026-11-14 23:45:00', 161),
  (DATE '2026-11-14', 'Meta Ads', 'CAM-02', 7390, 211, 12, 13445, 42960, TIMESTAMP '2026-11-14 23:45:00', 163),
  (DATE '2026-11-14', 'TikTok Ads', 'CAM-01', 7690, 222, 15, 13960, 45900, TIMESTAMP '2026-11-14 23:45:00', 165),
  (DATE '2026-11-14', 'TikTok Ads', 'CAM-02', 7950, 231, 15, 14345, 45900, TIMESTAMP '2026-11-14 23:45:00', 167);
CREATE TEMP TABLE platform_totals (report_date DATE, platform STRING, campaign_id STRING, spend_cents INT64, conversions INT64);
INSERT INTO platform_totals VALUES
  (DATE '2026-11-01', 'Google Ads', 'CAM-01', 6500, 4),
  (DATE '2026-11-01', 'Google Ads', 'CAM-02', 6885, 4),
  (DATE '2026-11-01', 'Meta Ads', 'CAM-01', 7400, 7),
  (DATE '2026-11-01', 'Meta Ads', 'CAM-02', 7785, 7),
  (DATE '2026-11-01', 'TikTok Ads', 'CAM-01', 8300, 10),
  (DATE '2026-11-01', 'TikTok Ads', 'CAM-02', 8685, 10),
  (DATE '2026-11-02', 'Google Ads', 'CAM-01', 7720, 5),
  (DATE '2026-11-02', 'Google Ads', 'CAM-02', 8105, 5),
  (DATE '2026-11-02', 'Meta Ads', 'CAM-01', 8620, 8),
  (DATE '2026-11-02', 'Meta Ads', 'CAM-02', 9005, 8),
  (DATE '2026-11-02', 'TikTok Ads', 'CAM-01', 9520, 11),
  (DATE '2026-11-02', 'TikTok Ads', 'CAM-02', 9905, 11),
  (DATE '2026-11-03', 'Google Ads', 'CAM-01', 8940, 6),
  (DATE '2026-11-03', 'Google Ads', 'CAM-02', 9325, 6),
  (DATE '2026-11-03', 'Meta Ads', 'CAM-01', 9840, 9),
  (DATE '2026-11-03', 'Meta Ads', 'CAM-02', 10225, 9),
  (DATE '2026-11-03', 'TikTok Ads', 'CAM-01', 10740, 12),
  (DATE '2026-11-03', 'TikTok Ads', 'CAM-02', 11125, 12),
  (DATE '2026-11-04', 'Google Ads', 'CAM-01', 10160, 7),
  (DATE '2026-11-04', 'Google Ads', 'CAM-02', 10545, 7),
  (DATE '2026-11-04', 'Meta Ads', 'CAM-01', 11060, 10),
  (DATE '2026-11-04', 'Meta Ads', 'CAM-02', 11445, 10),
  (DATE '2026-11-04', 'TikTok Ads', 'CAM-01', 11960, 13),
  (DATE '2026-11-04', 'TikTok Ads', 'CAM-02', 12345, 13),
  (DATE '2026-11-05', 'Google Ads', 'CAM-01', 7980, 8),
  (DATE '2026-11-05', 'Google Ads', 'CAM-02', 8365, 8),
  (DATE '2026-11-05', 'Meta Ads', 'CAM-01', 8880, 11),
  (DATE '2026-11-05', 'Meta Ads', 'CAM-02', 9265, 11),
  (DATE '2026-11-05', 'TikTok Ads', 'CAM-01', 9780, 14),
  (DATE '2026-11-05', 'TikTok Ads', 'CAM-02', 10165, 14),
  (DATE '2026-11-06', 'Google Ads', 'CAM-01', 9200, 9),
  (DATE '2026-11-06', 'Google Ads', 'CAM-02', 9585, 9),
  (DATE '2026-11-06', 'Meta Ads', 'CAM-01', 10100, 12),
  (DATE '2026-11-06', 'Meta Ads', 'CAM-02', 10485, 12),
  (DATE '2026-11-06', 'TikTok Ads', 'CAM-01', 11000, 15),
  (DATE '2026-11-06', 'TikTok Ads', 'CAM-02', 11385, 15),
  (DATE '2026-11-07', 'Google Ads', 'CAM-01', 10420, 10),
  (DATE '2026-11-07', 'Google Ads', 'CAM-02', 10805, 10),
  (DATE '2026-11-07', 'Meta Ads', 'CAM-01', 11320, 13),
  (DATE '2026-11-07', 'Meta Ads', 'CAM-02', 11705, 13),
  (DATE '2026-11-07', 'TikTok Ads', 'CAM-01', 12220, 8),
  (DATE '2026-11-07', 'TikTok Ads', 'CAM-02', 12605, 8),
  (DATE '2026-11-08', 'Google Ads', 'CAM-01', 11640, 11),
  (DATE '2026-11-08', 'Google Ads', 'CAM-02', 12025, 11),
  (DATE '2026-11-08', 'Meta Ads', 'CAM-01', 12540, 6),
  (DATE '2026-11-08', 'Meta Ads', 'CAM-02', 12925, 6),
  (DATE '2026-11-08', 'TikTok Ads', 'CAM-01', 13440, 9),
  (DATE '2026-11-08', 'TikTok Ads', 'CAM-02', 13825, 9),
  (DATE '2026-11-09', 'Google Ads', 'CAM-01', 9460, 4),
  (DATE '2026-11-09', 'Google Ads', 'CAM-02', 9845, 4),
  (DATE '2026-11-09', 'Meta Ads', 'CAM-01', 10360, 7),
  (DATE '2026-11-09', 'Meta Ads', 'CAM-02', 10745, 7),
  (DATE '2026-11-09', 'TikTok Ads', 'CAM-01', 11260, 10),
  (DATE '2026-11-09', 'TikTok Ads', 'CAM-02', 11645, 10),
  (DATE '2026-11-10', 'Google Ads', 'CAM-01', 10680, 5),
  (DATE '2026-11-10', 'Google Ads', 'CAM-02', 11065, 5),
  (DATE '2026-11-10', 'Meta Ads', 'CAM-01', 11580, 8),
  (DATE '2026-11-10', 'Meta Ads', 'CAM-02', 11965, 8),
  (DATE '2026-11-10', 'TikTok Ads', 'CAM-01', 12480, 11),
  (DATE '2026-11-10', 'TikTok Ads', 'CAM-02', 12865, 11),
  (DATE '2026-11-11', 'Google Ads', 'CAM-01', 11900, 6),
  (DATE '2026-11-11', 'Google Ads', 'CAM-02', 12285, 6),
  (DATE '2026-11-11', 'Meta Ads', 'CAM-01', 12800, 9),
  (DATE '2026-11-11', 'Meta Ads', 'CAM-02', 13185, 9),
  (DATE '2026-11-11', 'TikTok Ads', 'CAM-01', 13700, 12),
  (DATE '2026-11-11', 'TikTok Ads', 'CAM-02', 14085, 12),
  (DATE '2026-11-12', 'Google Ads', 'CAM-01', 13120, 7),
  (DATE '2026-11-12', 'Google Ads', 'CAM-02', 13505, 7),
  (DATE '2026-11-12', 'Meta Ads', 'CAM-01', 14020, 10),
  (DATE '2026-11-12', 'Meta Ads', 'CAM-02', 14405, 10),
  (DATE '2026-11-12', 'TikTok Ads', 'CAM-01', 14920, 13),
  (DATE '2026-11-12', 'TikTok Ads', 'CAM-02', 15305, 13),
  (DATE '2026-11-13', 'Google Ads', 'CAM-01', 10940, 8),
  (DATE '2026-11-13', 'Google Ads', 'CAM-02', 11325, 8),
  (DATE '2026-11-13', 'Meta Ads', 'CAM-01', 11840, 11),
  (DATE '2026-11-13', 'Meta Ads', 'CAM-02', 12225, 11),
  (DATE '2026-11-13', 'TikTok Ads', 'CAM-01', 12740, 14),
  (DATE '2026-11-13', 'TikTok Ads', 'CAM-02', 13125, 14),
  (DATE '2026-11-14', 'Google Ads', 'CAM-01', 12160, 9),
  (DATE '2026-11-14', 'Google Ads', 'CAM-02', 12545, 9),
  (DATE '2026-11-14', 'Meta Ads', 'CAM-01', 13060, 12),
  (DATE '2026-11-14', 'Meta Ads', 'CAM-02', 13445, 12),
  (DATE '2026-11-14', 'TikTok Ads', 'CAM-01', 13960, 15),
  (DATE '2026-11-14', 'TikTok Ads', 'CAM-02', 14345, 15);

-- GoogleSQL. Run after defining the temporary input tables.
CREATE TEMP TABLE campaign_daily AS
WITH ranked AS (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY report_date, platform, campaign_id
      ORDER BY loaded_at DESC, load_id DESC
    ) AS load_rank
  FROM raw_campaigns
)
SELECT report_date, platform, campaign_id, impressions, clicks,
       conversions, spend_cents, revenue_cents
FROM ranked
WHERE load_rank = 1;

CREATE TEMP TABLE campaign_qa AS
WITH keys AS (
  SELECT report_date, platform, campaign_id FROM campaign_daily
  UNION DISTINCT
  SELECT report_date, platform, campaign_id FROM platform_totals
)
SELECT k.report_date, k.platform, k.campaign_id,
       c.spend_cents AS warehouse_spend_cents,
       p.spend_cents AS export_spend_cents,
       c.spend_cents - p.spend_cents AS spend_gap_cents,
       c.conversions - p.conversions AS conversion_gap,
       CASE
         WHEN c.campaign_id IS NULL THEN 'missing in warehouse'
         WHEN p.campaign_id IS NULL THEN 'missing in export'
         WHEN c.spend_cents != p.spend_cents
           OR c.conversions != p.conversions THEN 'mismatch'
         ELSE 'match'
       END AS status
FROM keys k
LEFT JOIN campaign_daily c USING (report_date, platform, campaign_id)
LEFT JOIN platform_totals p USING (report_date, platform, campaign_id);

-- BigQuery assertions. A failed check stops the script before reporting.
ASSERT (
  SELECT COUNT(*) = 0 FROM campaign_qa WHERE status != 'match'
) AS 'Every campaign-day must match the source spend and conversion counts';

ASSERT (
  SELECT COUNT(*) = 0 FROM campaign_daily
  WHERE spend_cents < 0 OR clicks < 0 OR clicks > impressions
    OR conversions < 0 OR conversions > clicks
) AS 'Campaign counts and costs must be within the expected ranges';

ASSERT (
  SELECT COUNT(*) = 0
  FROM (
    SELECT report_date, platform, campaign_id
    FROM campaign_daily
    GROUP BY report_date, platform, campaign_id
    HAVING COUNT(*) != 1
  )
) AS 'Exactly one warehouse row per campaign, platform and date';

-- Select this result for the dashboard extract.
SELECT report_date, platform,
       SUM(impressions) AS impressions,
       SUM(clicks) AS clicks,
       SUM(conversions) AS conversions,
       SUM(spend_cents) AS spend_cents,
       SUM(revenue_cents) AS revenue_cents,
       SAFE_DIVIDE(SUM(clicks), SUM(impressions)) AS ctr,
       SAFE_DIVIDE(SUM(spend_cents), SUM(conversions)) / 100 AS cpa_usd,
       SAFE_DIVIDE(SUM(revenue_cents), SUM(spend_cents)) AS roas
FROM campaign_daily
GROUP BY report_date, platform
ORDER BY report_date, platform;

SELECT r.report_date, r.platform, SUM(r.spend_cents) AS raw_spend,
       MAX(p.export_spend) AS export_spend, COUNT(*) - MAX(p.source_rows) AS extra_rows
FROM raw_campaigns r
JOIN (
  SELECT report_date, platform, SUM(spend_cents) AS export_spend,
         COUNT(*) AS source_rows
  FROM platform_totals
  GROUP BY report_date, platform
) p USING (report_date, platform)
GROUP BY r.report_date, r.platform
ORDER BY r.report_date, r.platform;


WITH history AS (
  SELECT report_date, platform, campaign_id,
         COUNT(*) AS load_count, SUM(spend_cents) AS raw_spend_cents,
         MIN(spend_cents) AS min_spend, MAX(spend_cents) AS max_spend,
         MIN(conversions) AS min_conversions, MAX(conversions) AS max_conversions
  FROM raw_campaigns
  GROUP BY report_date, platform, campaign_id
)
SELECT q.*, h.load_count, h.raw_spend_cents,
       h.raw_spend_cents - q.export_spend_cents AS raw_gap_cents,
       CASE
         WHEN q.status != 'match' THEN 'reconciliation failed'
         WHEN h.load_count = 1 THEN 'single load'
         WHEN h.min_spend != h.max_spend
           OR h.min_conversions != h.max_conversions THEN 'corrected snapshot'
         ELSE 'retry duplicate'
       END AS load_event
FROM campaign_qa q
LEFT JOIN history h USING (report_date, platform, campaign_id)
ORDER BY report_date, platform, campaign_id;
