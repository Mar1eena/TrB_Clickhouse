CREATE TABLE TrB.HistoricCandle_Log
(
    instrument_uid		String,
    interval			Int8,
    time				DateTime64(6),
	candles_presence	Bool,
    number_of_candles	Int32
)
ENGINE = ReplacingMergeTree()
ORDER BY (instrument_uid, interval, time)