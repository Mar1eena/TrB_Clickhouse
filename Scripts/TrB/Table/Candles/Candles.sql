CREATE TABLE TrB.Candle
(
    `instrument_uid`		String,
    `interval`				Int8,
    `time`					DateTime64(6),
    `figi`					String,
    `open`					Decimal(18, 9),
    `high`					Decimal(18, 9),
    `low`					Decimal(18, 9),
    `close`					Decimal(18, 9),
    `volume`				Int64,
    `last_trade_ts`			DateTime64(6),
    `ticker`				String,
    `class_code`			String,
    `volume_buy`			Int64,
    `volume_sell`			Int64,
    `candle_source_type`	Int8
)
ENGINE = MergeTree()
ORDER BY (instrument_uid, interval, time)