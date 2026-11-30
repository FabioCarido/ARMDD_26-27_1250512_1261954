IF NOT EXISTS (SELECT 1 FROM sys.tables WHERE name = 'DimDate' AND schema_id = SCHEMA_ID('dbo'))
BEGIN
	CREATE TABLE [dbo].[DimDate](
		[DateKey] [int] IDENTITY(1,1) NOT NULL,
		[FullDate] [date] NOT NULL,
		[Year] [smallint] NOT NULL,
		[Month] [tinyint] NOT NULL,
		[WeekOfYear] [tinyint] NOT NULL,
		[DayOfMonth] [tinyint] NOT NULL,
		[Semester] [tinyint] NOT NULL,
		[Quarter] [tinyint] NOT NULL,
		[FourMonthPeriod] [tinyint] NOT NULL,
		[WeekdayName] [varchar](10) NOT NULL,
		[IsWeekend] [bit] NOT NULL,
		[IsLastDayOfMonth] [bit] NOT NULL,
		[MonthName] [varchar](10) NOT NULL,
		[Season] [varchar](6) NOT NULL,
	 CONSTRAINT [PK_DimDate] PRIMARY KEY CLUSTERED
	(
		[DateKey] ASC
	) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
	) ON [PRIMARY]
END

IF NOT EXISTS (SELECT 1 FROM sys.indexes WHERE name = 'UX_DimDate_FullDate' AND object_id = OBJECT_ID('[dbo].[DimDate]'))
	CREATE UNIQUE NONCLUSTERED INDEX [UX_DimDate_FullDate] ON [dbo].[DimDate]([FullDate] ASC)
	WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF,
		ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
