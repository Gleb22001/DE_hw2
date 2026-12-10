-- 1) батч в load_log
INSERT INTO load_log (business_date, rows_in_all)
VALUES (%(business_date)s::date, (SELECT COUNT(*) FROM "all"))
ON CONFLICT (business_date) DO NOTHING;
--%(business_date)s - это синтаксис psycopg2
-- 2) проставляем load_id в уже вставленные transactions
UPDATE transactions t
SET load_id = (SELECT id FROM load_log WHERE business_date = %(business_date)s::date)
WHERE t.trans_num IN (SELECT trans_num FROM "all");

DROP TABLE "all"; 