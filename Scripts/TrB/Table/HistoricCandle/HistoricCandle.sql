# При Decimal64(9) есть риск переполнения при целой части больше 999 999 999
CREATE TABLE IF NOT EXISTS TrB.hct
(	
	uid					String,
	interval 			Int32,
	time				DateTime64(4),
    open				Decimal64(9),
    high				Decimal64(9),
    low					Decimal64(9),
    close 				Decimal64(9),
    volume 				Int64,
    volume_buy 			Int64,
    volume_sell 		Int64,
    candle_source 		Int32,
    is_complete 		Bool
)
ENGINE = ReplacingMergeTree()
ORDER BY (uid, interval, time);

-- aggregation
CREATE TABLE IF NOT EXISTS TrB.hct_agg
(
    uid				String,
    interval		Int32,
    
    min_time		AggregateFunction(min, DateTime64(4)),
    max_time		AggregateFunction(max, DateTime64(4)),
    
    min_open		AggregateFunction(min, Decimal64(9)),
    max_open		AggregateFunction(max, Decimal64(9)),
    
    min_high		AggregateFunction(min, Decimal64(9)),
    max_high		AggregateFunction(max, Decimal64(9)),
    
    min_low			AggregateFunction(min, Decimal64(9)),
    max_low			AggregateFunction(max, Decimal64(9)),
    
    min_close		AggregateFunction(min, Decimal64(9)),
    max_close		AggregateFunction(max, Decimal64(9)),
    
    min_volume		AggregateFunction(min, Int64),
    max_volume		AggregateFunction(max, Int64),
    
    min_volume_buy	AggregateFunction(min, Int64),
    max_volume_buy	AggregateFunction(max, Int64),
    
    min_volume_sell	AggregateFunction(min, Int64),
    max_volume_sell	AggregateFunction(max, Int64),
    
    candles_count	AggregateFunction(count)
)
ENGINE = AggregatingMergeTree()
ORDER BY (uid, interval);

CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.hct_agg_mv
TO TrB.hct_agg
AS SELECT
    uid						AS uid,
    interval				AS interval,
    minState(time)			AS min_time,
    maxState(time)			AS max_time,
    
    minState(open)			AS min_open,
    maxState(open)			AS max_open,
    
    minState(high)			AS min_high,
    maxState(high)			AS max_high,
    
    minState(low)			AS min_low,
    maxState(low)			AS max_low,
    
    minState(close)			AS min_close,
    maxState(close)			AS max_close,
    
    minState(volume)		AS min_volume,
    maxState(volume)		AS max_volume,
    
    minState(volume_buy)	AS min_volume_buy,
    maxState(volume_buy)	AS max_volume_buy,
    
    minState(volume_sell)	AS min_volume_sell,
    maxState(volume_sell)	AS max_volume_sell,
    
    countState()			AS candles_count
FROM TrB.hct
GROUP BY (uid, interval);

-- last download
CREATE TABLE IF NOT EXISTS TrB.hct_last_download
(	
	uid					String,
	interval 			Int32,
    download_start		DateTime64(4),
    download_end		DateTime64(4)	
)
ENGINE = ReplacingMergeTree()
ORDER BY (uid, interval, download_start, download_end);

CREATE TABLE IF NOT EXISTS TrB.hct_last_download_agg
(
    uid				String,
    interval		Int32,
	max_time		AggregateFunction(max, DateTime64(4))
)
ENGINE = AggregatingMergeTree()
ORDER BY (uid, interval);

CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.hct_last_download_mv
TO TrB.hct_last_download_agg
AS SELECT
    uid						AS uid,
    interval				AS interval,
    maxState(download_end)	AS max_time
FROM TrB.hct_last_download
GROUP BY (uid, interval);

