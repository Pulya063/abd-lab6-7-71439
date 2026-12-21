-- 1. Indeksy (należy uzupełnić)
CREATE INDEX IF NOT EXISTS idx_zamowienia_data_kwota ON zamowienia(data_zam, kwota);
CREATE INDEX IF NOT EXISTS idx_zamowienia_klient_id  ON zamowienia(klient_id);
CREATE INDEX IF NOT EXISTS idx_klienci_miasto        ON klienci(miasto);

-- 2.   Aktualizacja statystyk tabel
ANALYZE klienci;
ANALYZE zamowienia;

-- 3. Zapytanie 1 po poprawce
EXPLAIN ANALYZE
SELECT k.email,
       COUNT(z.id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;

-- 4. Zapytanie 2 po poprawce
EXPLAIN ANALYZE
SELECT k.email,
       COUNT(z.id) AS ile_zamowien
FROM klienci k
LEFT JOIN zamowienia z ON z.klient_id = k.id
WHERE k.miasto = 'Rzeszów'
GROUP BY k.id, k.email;