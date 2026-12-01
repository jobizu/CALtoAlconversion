report 65014 "Process Project Honoraria"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Payroll PeriodX"; "Payroll PeriodX")
        {
            DataItemTableView = where(Closed = const(false));
            RequestFilterFields = "Starting Date";

            trigger OnAfterGetRecord()
            begin
                Effort.RESET;
                Effort.SETRANGE(Blocked,FALSE);
                Effort.SETFILTER("Monthly Earned Amount(LCY)",'<>%1',0);
                IF Effort.FIND('-') THEN BEGIN
                  REPEAT
                    IF (("Payroll PeriodX"."Starting Date">=Effort."Starting Pay Period") AND
                        ("Payroll PeriodX"."Starting Date"<=Effort."Ending Pay Period")) THEN BEGIN
                          Effort.CALCFIELDS("Employee No");
                          AssigntMatrix.INIT;
                          AssigntMatrix."Employee No":=Effort."Employee No";
                          AssigntMatrix.Type:=AssigntMatrix.Type::Payment;
                          AssigntMatrix.Code:=Effort."Payroll Earning Code";
                          AssigntMatrix."Effective Start Date":=Effort."Starting Pay Period";
                          AssigntMatrix."Effective End Date":=Effort."Ending Pay Period";
                          AssigntMatrix."Payroll Period":="Payroll PeriodX"."Starting Date";
                          AssigntMatrix.Amount:=Effort."Monthly Earned Amount(LCY)";
                          AssigntMatrix.Description:=Effort."Earning Description";
                          AssigntMatrix.Taxable:=TRUE;
                          AssigntMatrix."Job No":=Effort."Project No";
                          AssigntMatrix."Job Task No":=Effort."Task No";
                          AssigntMatrix.INSERT(TRUE);

                   END;
                  UNTIL Effort.NEXT=0;
                END;
            end;

            trigger OnPostDataItem()
            begin
                MESSAGE('Project Honoraria processed successfully');
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ProcessProjectHonoraria.rdlc';
        }
    }

    var
        Effort: Record "Effort & Payroll Matrix";
        AssigntMatrix: Record "Assignment Matrix-X";
        PayrollPeriod: Date;
}
