CREATE TABLE IF NOT EXISTS TrB.hc
(	
	uid					String,
	interval 			Int8,
	time				DateTime64(3),
    open				Decimal(18, 9),
    high				Decimal(18, 9),
    low					Decimal(18, 9),
    close 				Decimal(18, 9),
    volume 				Int64,
    volume_buy 			Int64,
    volume_sell 		Int64,
    candle_source 		Int8,
    is_complete 		Bool
)
ENGINE = ReplacingMergeTree()
ORDER BY (uid, interval, time);

-- maxmin
CREATE TABLE IF NOT EXISTS TrB.hc_agg
(
    uid				String,
    interval		Int8,
    minTime			AggregateFunction(min, DateTime64(3)),
    maxTime			AggregateFunction(max, DateTime64(3))
)
ENGINE = AggregatingMergeTree()
ORDER BY (uid, interval);

CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.hc_agg_mv
TO TrB.hc_agg
AS SELECT
    uid				AS uid,
    interval		AS interval,
    minState(time)	AS minTime,
    maxState(time)	AS maxTime
FROM TrB.hc
GROUP BY (uid, interval);

-- last download
CREATE TABLE IF NOT EXISTS TrB.hc_last_download
(	
	uid					String,
	interval 			Int8,
    download_start		DateTime64(3),
    download_end		DateTime64(3)
)
ENGINE = ReplacingMergeTree()
ORDER BY (uid, interval);

CREATE MATERIALIZED VIEW IF NOT EXISTS TrB.hc_last_download_agg_mv
TO TrB.hc_agg
AS SELECT
    uid						AS uid,
    interval				AS interval,
    maxState(download_end)	AS maxTime
FROM TrB.hc_last_download
GROUP BY (uid, interval);

