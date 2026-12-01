report 69017 "Update Loan Opening Bal"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Assignment Matrix-X"; "Assignment Matrix-X")
        {
            DataItemTableView = sorting("Employee No", Type, Code, "Payroll Period", "Reference No") order(ascending) where(Type = const(Deduction), Closed = const(false));
            RequestFilterFields = Code, "Payroll Period", "Employee No";

            trigger OnAfterGetRecord()
            begin
                IF Ded.GET("Assignment Matrix-X".Code) THEN BEGIN
                  IF Ded."Balance Type"=Ded."Balance Type"::Decreasing THEN
                    "Assignment Matrix-X"."Opening Balance":="Assignment Matrix-X"."Closing Balance"-"Assignment Matrix-X".Amount;
                   IF Ded."Balance Type"=Ded."Balance Type"::Increasing THEN
                    "Assignment Matrix-X"."Opening Balance":="Assignment Matrix-X"."Closing Balance"+"Assignment Matrix-X".Amount;
                  END;
                  "Assignment Matrix-X".MODIFY;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdateLoanOpeningBal.rdlc';
        }
    }

    var
        Ded: Record DeductionsX;
}
