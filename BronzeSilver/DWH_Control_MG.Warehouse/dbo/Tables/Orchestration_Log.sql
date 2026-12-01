CREATE TABLE [dbo].[Orchestration_Log] (
    [OrchRunID]    UNIQUEIDENTIFIER NULL,
    [PipelineName] VARCHAR (100)    NULL,
    [Environment]  VARCHAR (10)     NULL,
    [StartTime]    DATETIME2 (6)    NULL,
    [EndTime]      DATETIME2 (6)    NULL,
    [BronzeStatus] VARCHAR (20)     NULL,
    [SilverStatus] VARCHAR (20)     NULL,
    [GoldStatus]   VARCHAR (20)     NULL,
    [Status]       VARCHAR (20)     NULL,
    [FailedStage]  VARCHAR (20)     NULL,
    [ErrorMessage] VARCHAR (4000)   NULL
);


GO