-- Добавляет периоды для каждого инструмента

INSERT INTO TrB.HistoricCandle_periods (instrument_uid, interval, day, candlesCount)
SELECT 
    sh.uid					AS instrument_uid,
    1						AS interval,
    sh.start_date + number	AS day,
    0						AS candlesCount
FROM (
    SELECT 
        uid, 
        toDate(first_1min_candle_date) AS start_date,
        toDate(now()) AS end_date
    FROM TrB.Shares
    WHERE toUnixTimestamp(first_1min_candle_date) > 0
    GROUP BY uid, first_1min_candle_date
) AS sh
ARRAY JOIN range(0, toUInt32(dateDiff('day', sh.start_date, sh.end_date)) + 1) AS number;

INSERT INTO TrB.HistoricCandle_periods
SELECT
    instrument_uid,
    interval,
    toDate(time) AS day,
    sum(toUInt64(1)) AS candlesCount
FROM TrB.HistoricCandle
GROUP BY instrument_uid, interval, toDate(time);

INSERT INTO TrB.HistoricCandle_periods (instrument_uid, interval, day, candlesCount)
SELECT 
    grid.uid AS instrument_uid,
    1 AS interval,
    grid.day AS day,
    ifNull(stats.cnt, 0) AS candlesCount -- Заменено на ifNull
FROM (
    /* 1. Генерируем полную сетку дат */
    SELECT 
        uid, 
        toDate(first_1min_candle_date) + number AS day
    FROM TrB.Shares
    ARRAY JOIN range(0, toUInt32(dateDiff('day', toDate(first_1min_candle_date), toDate(now()))) + 1) AS number
    WHERE toUnixTimestamp(first_1min_candle_date) > 0
    GROUP BY uid, first_1min_candle_date, day
) AS grid
LEFT JOIN (
    /* 2. Считаем реальные свечи */
    SELECT 
        instrument_uid, 
        toDate(time) AS day, 
        count() AS cnt
    FROM TrB.HistoricCandle
    WHERE interval = 1
    GROUP BY instrument_uid, day
) AS stats 
ON grid.uid = stats.instrument_uid AND grid.day = stats.day;

OPTIMIZE TABLE TrB.HistoricCandle_periods FINAL