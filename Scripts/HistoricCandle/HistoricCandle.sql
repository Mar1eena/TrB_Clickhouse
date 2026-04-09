CREATE TABLE IF NOT EXISTS TrB.HistoricCandle
(	
	`instrument_uid` 	String,
	`interval` 			Int8,
	`time`				DateTime64(6),
    `open`				Decimal(18, 9),
    `high`				Decimal(18, 9),
    `low`				Decimal(18, 9),
    `close` 			Decimal(18, 9),
    `volume` 			Int64,
    `volume_buy` 		Int64,
    `volume_sell` 		Int64,
    `candle_source` 	Int8,
    `is_complete` 		Bool
)
ENGINE = ReplacingMergeTree()
ORDER BY (instrument_uid, interval, time);

CREATE TABLE IF NOT EXISTS TrB.HistoricCandle_agg
(
    `instrument_uid`	String,
    `interval`			Int8,
    `time`				AggregateFunction(max, DateTime64(6))
)
ENGINE = AggregatingMergeTree()
ORDER BY (instrument_uid, interval);

CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.HistoricCandle_agg_mv TO TrB.HistoricCandle_agg
AS SELECT
    instrument_uid 	AS instrument_uid,
    interval 		AS interval,
    maxState(time) 	AS time
FROM TrB.HistoricCandle
GROUP by instrument_uid, interval

-- Таблица ошибок при загрузке
CREATE TABLE IF NOT EXISTS TrB.HistoricCandle_missed
(	
	`instrument_uid` 	String,
	`interval` 			Int8,
	`from`				DateTime64(6),
	`to`				DateTime64(6)
)
ENGINE = ReplacingMergeTree()
ORDER BY (instrument_uid, interval, time);

