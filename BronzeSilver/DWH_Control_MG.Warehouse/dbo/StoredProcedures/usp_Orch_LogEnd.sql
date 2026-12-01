CREATE   PROCEDURE dbo.usp_Orch_LogEnd(
      @OrchRunID    UNIQUEIDENTIFIER
    , @Status       VARCHAR(20)               -- Success / Failed
    , @FailedStage  VARCHAR(20)   = NULL      -- NULL / Bronze / Silver / Gold
    , @ErrorMessage VARCHAR(4000) = NULL )
AS
BEGIN
    UPDATE dbo.Orchestration_Log
    SET EndTime      = GETDATE()
      , Status       = @Status
      , FailedStage  = @FailedStage
      , ErrorMessage = LEFT(@ErrorMessage, 4000)
      -- ჩავარდნილ ეტაპამდე: Success, თავად ეტაპი: Failed, მის შემდეგ: Skipped
      , BronzeStatus = CASE WHEN @FailedStage = 'Bronze' THEN 'Failed' ELSE 'Success' END
      , SilverStatus = CASE WHEN @FailedStage = 'Silver' THEN 'Failed'
                            WHEN @FailedStage = 'Bronze' THEN 'Skipped'
                            ELSE 'Success' END
      , GoldStatus   = CASE WHEN @FailedStage = 'Gold'   THEN 'Failed'
                            WHEN @FailedStage IN ('Bronze', 'Silver') THEN 'Skipped'
                            ELSE 'Success' END
    WHERE OrchRunID = @OrchRunID;
END

GO