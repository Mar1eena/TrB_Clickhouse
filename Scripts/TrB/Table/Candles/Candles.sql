CREATE table IF NOT EXISTS TrB.ct
(
    `uid`					String,
    `interval`				Int32,
    `time`					DateTime64(4),
    `figi`					String,
    `open`					Decimal64(9),
    `high`					Decimal64(9),
    `low`					Decimal64(9),
    `close`					Decimal64(9),
    `volume`				Int64,
    `last_trade_ts`			DateTime64(4),
    `ticker`				String,
    `class_code`			String,
    `volume_buy`			Int64,
    `volume_sell`			Int64,
    `candle_source_type`	Int32
)
ENGINE = ReplacingMergeTree()
ORDER BY (uid, interval, time);

--CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.ct_mv
--TO TrB.hct
--AS SELECT
--    uid         AS uid,
--    interval    AS interval,
--    time        AS time,
--    open        AS open,
--    high        AS high,
--    low         AS low,
--    close       AS close,
--    volume      AS volume,
--    volume_buy  AS volume_buy,
--    volume_sell AS volume_sell
--FROM TrB.ct
--GROUP BY (uid, interval, time);