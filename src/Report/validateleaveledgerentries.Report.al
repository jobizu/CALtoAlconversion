report 50000 "validate leave ledger entries"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Leave Ledger Entries"; "HR Leave Ledger Entries")
        {

            trigger OnAfterGetRecord()
            begin
                HrLeavePeriods.RESET;
                HrLeavePeriods.SETRANGE(Closed,FALSE);
                IF HrLeavePeriods.FINDSET THEN BEGIN
                  IF "HR Leave Ledger Entries"."Posting Date">=HrLeavePeriods.Starts THEN
                    BEGIN
                      "HR Leave Ledger Entries"."Current Period":=TRUE;
                      "HR Leave Ledger Entries".MODIFY;
                      END;


                  END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/validateleaveledgerentries.rdlc';
        }
    }

    var
        HrLeavePeriods: Record "HR Leave Periods";
}
