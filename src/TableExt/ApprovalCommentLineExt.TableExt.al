tableextension 50055 "Approval Comment Line Ext" extends "Approval Comment Line"
{
    fields
    {
        field(50000; "Approved Days"; Decimal)
        {
            Caption = 'Approved Days';

            trigger OnValidate()
            begin
                //CALCULATE THE END DATE AND RETURN DATE
                BEGIN
                IF ("Approved Days" <> 0) AND ("Approved Start Date" <> 0D) THEN
                "Approved Return Date" := HRLeaveApp.DetermineLeaveReturnDate("Approved Start Date","Approved Days");
                //"Approved End Date" := HRLeaveApp.DeterminethisLeaveEndDate(RetDate);
                //MODIFY;
                END;
            end;
        }
        field(50001; "Approved Start Date"; Date)
        {

            trigger OnValidate()
            begin
                //CALCULATE THE END DATE AND RETURN DATE
                BEGIN
                IF ("Approved Days" <> 0) AND ("Approved Start Date" <> 0D) THEN
                "Approved Return Date" := HRLeaveApp.DetermineLeaveReturnDate("Approved Start Date","Approved Days");
                //"Approved End Date" := HRLeaveApp.DeterminethisLeaveEndDate(RetDate);
                //MODIFY;
                END;
            end;
        }
        field(50002; "Approved Return Date"; Date)
        {
        }
        field(50003; Reason; Text[100])
        {
        }
        field(50004; "Leave Allowance Granted"; Boolean)
        {
        }
    }

    var
        HRLeaveApp: Record "HR Leave Application";
}
