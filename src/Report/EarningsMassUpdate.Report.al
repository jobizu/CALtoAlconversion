report 69011 "Earnings Mass Update"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem(Employee; Employee)
        {
            column(No_Employee; Employee."No.")
            {
            }
            column(FirstName_Employee; Employee."First Name")
            {
            }
            column(MiddleName_Employee; Employee."Middle Name")
            {
            }
            column(LastName_Employee; Employee."Last Name")
            {
            }

            trigger OnAfterGetRecord()
            begin

                PayrollRun.DefaultAssignment(Employee);
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/EarningsMassUpdate.rdlc';
        }
    }

    var
        Direction: Option " ",Increase,Decrease;
        UpdateType: Option " ",Percentage,FlatAmount;
        FlatAmount: Decimal;
        Percentage: Decimal;
        ActionType: Option " ",Add,Modify;
        Assignmat: Record "Assignment Matrix-X";
        EarningRec: Record EarningsX;
        PayPeriod: Record "Payroll PeriodX";
        BeginDate: Date;
        PayrollRun: Report "Payroll Run";

    procedure GetEarnings(var EarnRec: Record EarningsX)
    begin
        EarningRec:=EarnRec;
    end;

    procedure GetPayPeriod()
    begin
        PayPeriod.SETRANGE(PayPeriod."Close Pay",FALSE);
        IF PayPeriod.FIND('-') THEN
        BEGIN
         //PayPeriodtext:=PayPeriod.Name;
         BeginDate:=PayPeriod."Starting Date";
        END;
    end;
}
