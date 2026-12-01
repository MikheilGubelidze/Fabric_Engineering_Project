CREATE   PROCEDURE dbo.usp_Orch_LogStart(
      @OrchRunID    UNIQUEIDENTIFIER
    , @PipelineName VARCHAR(100)
    , @Environment  VARCHAR(10) )
AS
BEGIN
    INSERT INTO dbo.Orchestration_Log
        (OrchRunID, PipelineName, Environment, StartTime,
         BronzeStatus, SilverStatus, GoldStatus, Status)
    VALUES (@OrchRunID, @PipelineName, @Environment, GETDATE(),
            'Pending', 'Pending', 'Pending', 'Running');
END

GO