page 69093 "Directors Payroll Period"
{
    SourceTable = "Directorsl PeriodX";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field(Name; Name)
                {
                }
                field("New Fiscal Year"; "New Fiscal Year")
                {
                }
                field(Closed; Closed)
                {
                }
                field("Date Locked"; "Date Locked")
                {
                }
                field(Status; Status)
                {
                }
                field("Pay Date"; "Pay Date")
                {
                }
                field("Close Pay"; "Close Pay")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Create Directors Period")
            {
                RunObject = report "Create Director PeriodX";
                Ellipsis = true;
                Promoted = true;
                Image = CreateYear;
                PromotedCategory = Process;
            }
            action("Close Directors Period")
            {
                Promoted = true;
                Image = CloseYear;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    //IF Rec.Status<>Status::Released THEN
                     // ERROR('Payroll period must be APPROVED before closing. Please check!!');
                    IF Rec.Closed=TRUE THEN
                      ERROR('Payroll period has already been closed.Please Check!!');

                    IF NOT CONFIRM('You are about to close the current Pay period are you sure you want to do this?'+ //
                    ' Make sure all reports are correct before closing the current pay period, Go ahead?',FALSE) THEN
                    EXIT;

                     ClosingFunction.GetCurrentPeriod(Rec);
                     ClosingFunction.RUN;
                end;
            }
        }
    }

    var
        ClosingFunction: Report "Close Directors Pay period";
}
