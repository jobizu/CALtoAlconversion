report 69003 "Create Payroll Period"
{
    Caption = 'Create Fiscal Year';
    ProcessingOnly = true;
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000003)
                {
                    Caption = 'Options';
                    field(FiscalYearStartDate; FiscalYearStartDate)
                    {
                        Caption = 'Starting Date';
                    }
                    field(NoOfPeriods; NoOfPeriods)
                    {
                        Caption = 'No. of Periods';
                    }
                    field(PeriodLength; PeriodLength)
                    {
                        Caption = 'Period Length';
                    }
                }
            }
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/CreatePayrollPeriod.rdlc';
        }
    }

    var
        Text000: Label 'The new fiscal year begins before an existing fiscal year, so the new year will be closed automatically.\\';
        Text001: Label 'Do you want to create and close the fiscal year?';
        Text002: Label 'Once you create the new fiscal year you cannot change its starting date.\\';
        Text003: Label 'Do you want to create the fiscal year?';
        Text004: Label 'It is only possible to create new fiscal years before or after the existing ones.';
        AccountingPeriod: Record "Payroll PeriodX";
        NoOfPeriods: Integer;
        PeriodLength: DateFormula;
        FiscalYearStartDate: Date;
        FirstPeriodStartDate: Date;
        LastPeriodStartDate: Date;
        FirstPeriodLocked: Boolean;
        i: Integer;

    trigger OnPreReport()
    begin
        AccountingPeriod."Starting Date" := FiscalYearStartDate;
        AccountingPeriod.TESTFIELD("Starting Date");

        IF AccountingPeriod.FIND('-') THEN BEGIN
          FirstPeriodStartDate := AccountingPeriod."Starting Date";
          FirstPeriodLocked := AccountingPeriod."Date Locked";
          IF (FiscalYearStartDate < FirstPeriodStartDate) AND FirstPeriodLocked THEN
            IF NOT
               CONFIRM(
                 Text000 +
                 Text001)
            THEN
              EXIT;
          IF AccountingPeriod.FIND('+') THEN
            LastPeriodStartDate := AccountingPeriod."Starting Date";
        END ELSE
          IF NOT
             CONFIRM(
               Text002 +
               Text003)
          THEN
            EXIT;

        FOR i := 1 TO NoOfPeriods + 1 DO BEGIN
          IF (FiscalYearStartDate <= FirstPeriodStartDate) AND (i = NoOfPeriods + 1) THEN
            EXIT;

          IF (FirstPeriodStartDate <> 0D) THEN
            IF (FiscalYearStartDate >= FirstPeriodStartDate) AND (FiscalYearStartDate < LastPeriodStartDate) THEN
              ERROR(Text004);
          AccountingPeriod.INIT;
          AccountingPeriod."Starting Date" := FiscalYearStartDate;
          AccountingPeriod.VALIDATE("Starting Date");
          IF (i = 1) OR (i = NoOfPeriods + 1) THEN
            AccountingPeriod."New Fiscal Year" := TRUE;
          IF (FirstPeriodStartDate = 0D) AND (i = 1) THEN
            AccountingPeriod."Date Locked" := TRUE;
          IF (AccountingPeriod."Starting Date" < FirstPeriodStartDate) AND FirstPeriodLocked THEN BEGIN
            AccountingPeriod.Closed := TRUE;
            AccountingPeriod."Date Locked" := TRUE;
          END;
          IF NOT AccountingPeriod.FIND('=') THEN
            AccountingPeriod.INSERT;
          FiscalYearStartDate := CALCDATE(PeriodLength,FiscalYearStartDate);
        END;
    end;
}
