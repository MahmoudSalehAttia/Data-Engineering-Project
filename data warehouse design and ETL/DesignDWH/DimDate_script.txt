CREATE TABLE DimDate (
    Date_id INT PRIMARY KEY,                 -- YYYYMMDD format as an integer
    FullDate DATE NOT NULL,                  -- Date in full format
    Year INT NOT NULL,                       -- Year (e.g., 2024)
    Quarter INT NOT NULL,                    -- Quarter of the year (1-4)
    Month INT NOT NULL,                      -- Month of the year (1-12)
    Day INT NOT NULL,                        -- Day of the month (1-31)
    DayOfWeek INT NOT NULL,                  -- Day of the week (1=Monday, 7=Sunday)
    DayName VARCHAR(10) NOT NULL,            -- Day name (e.g., 'Monday')
    MonthName VARCHAR(10) NOT NULL,          -- Month name (e.g., 'January')
    -- IsWeekend BIT,                           -- Indicator for weekend (1=Yes, 0=No)
	--  FiscalYear INT,                          -- Fiscal year (customizable based on organization)
    -- FiscalQuarter INT,                       -- Fiscal quarter
    -- WeekOfYear INT                           -- Week number of the year (1-53)
);

-- Optional: Populate the table with dates
-- Here is a sample script to insert data for one year

DECLARE @StartDate DATE = '2023-9-26';
DECLARE @EndDate DATE = '2024-9-25';

WHILE @StartDate <= @EndDate
BEGIN
    INSERT INTO DimDate (
        Date_id, FullDate, Year, Quarter, Month, Day, 
        DayOfWeek, DayName, MonthName --, IsWeekend, 
        -- FiscalYear, FiscalQuarter, WeekOfYear
    )
    VALUES (
        CONVERT(INT, FORMAT(@StartDate, 'yyyyMMdd')),  -- Date_id
        @StartDate,                                   -- FullDate
        YEAR(@StartDate),                             -- Year
        DATEPART(QUARTER, @StartDate),                -- Quarter
        MONTH(@StartDate),                            -- Month
        DAY(@StartDate),                              -- Day
        DATEPART(WEEKDAY, @StartDate),                -- DayOfWeek
        DATENAME(WEEKDAY, @StartDate),                -- DayName
        DATENAME(MONTH, @StartDate)                  -- MonthName
        --, CASE WHEN DATEPART(WEEKDAY, @StartDate) IN (1, 7) THEN 1 ELSE 0 END,  -- IsWeekend
        -- YEAR(@StartDate),                             -- FiscalYear
        -- DATEPART(QUARTER, @StartDate),                -- FiscalQuarter
        -- DATEPART(WEEK, @StartDate)                    -- WeekOfYear
    );
    
    SET @StartDate = DATEADD(DAY, 1, @StartDate);
END;
