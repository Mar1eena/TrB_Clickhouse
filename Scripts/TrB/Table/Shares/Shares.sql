CREATE TABLE IF NOT EXISTS TrB.Shares
(
    uid                         String,     	-- Уникальный идентификатор инструмента
    figi                        String,      	-- FIGI-идентификатор инструмента
    ticker                      String,      	-- Тикер инструмента
    class_code                  String,      	-- Класс-код (секция торгов)
    isin                        String,      	-- ISIN-идентификатор инструмента
    lot                         Int32,       	-- Лотность инструмента
    currency                    String,      	-- Валюта расчетов
    klong						Decimal(18, 9),	-- Коэф. ставки риска длинной позиции (КСУР)
    kshort						Decimal(18, 9),	-- Коэф. ставки риска короткой позиции (КСУР)
    dlong						Decimal(18, 9),	-- Ставка риска нач. маржи для КСУР лонг
    dshort						Decimal(18, 9),	-- Ставка риска нач. маржи для КСУР шорт
    dlong_min					Decimal(18, 9),	-- Ставка риска нач. маржи для КПУР лонг
    dshort_min					Decimal(18, 9),	-- Ставка риска нач. маржи для КПУР шорт
    short_enabled_flag			Bool,			-- Доступность операций в шорт
    name						String,			-- Название инструмента
    exchange					String,			-- Торговая площадка
    ipo_date					DateTime64(6),	-- Дата IPO
    issue_size					Int64,			-- Размер выпуска
    country_of_risk				String,			-- Код страны риска
    country_of_risk_name		String,			-- Наименование страны риска
    sector						String,			-- Сектор экономики
    issue_size_plan				Int64,			-- Плановый размер выпуска
    nominal_currency            String,      	-- Валюта номинала
    nominal_units               Int64,       	-- Номинал (целая часть)
    nominal_nano                Int32,       	-- Номинал (дробная часть 10^-9)		
    trading_status				Int32,			-- Текущий режим торгов
    otc_flag					Bool,			-- Внебиржевой инструмент
    buy_available_flag			Bool,			-- Доступность покупки
    sell_available_flag			Bool,			-- Доступность продажи
    div_yield_flag				Bool,			-- Наличие дивидендной доходности
    share_type					Int32,			-- Тип акции
    min_price_increment			Decimal(18, 9),	-- Шаг цены
    api_trade_available_flag	Bool,			-- Доступность торгов через API
    real_exchange				Int32,			-- Реальная площадка расчетов
    position_uid				String,			-- ID позиции инструмента
    asset_uid					String,			-- ID актива
    instrument_exchange			Int32,			-- Тип площадки торговли
    required_tests				Array(String),	-- Необходимые тесты для торгов
    for_iis_flag				Bool,			-- Доступность для ИИС
    for_qual_investor_flag		Bool,			-- Только для квал. инвесторов
    weekend_flag				Bool,			-- Доступность торгов по выходным
    blocked_tca_flag			Bool,			-- Флаг заблокированного ТКС
    liquidity_flag				Bool,			-- Достаточная ликвидность
    first_1min_candle_date      DateTime64(6), 	-- Дата первой минутной свечи
    first_1day_candle_date      DateTime64(6), 	-- Дата первой дневной свечи
    brand_logo_name				String,			-- Название логотипа бренда
    brand_logo_base_color		String,			-- Основной цвет логотипа бренда
    brand_text_color			String,			-- Цвет текста бренда
    dlong_client				Decimal(18, 9),	-- Ставка риска в лонг (с учетом риска клиента)
    dshort_client				Decimal(18, 9),	-- Ставка риска в шорт (с учетом риска клиента)
    Sign						Int8
)
ENGINE = ReplacingMergeTree()
ORDER BY uid