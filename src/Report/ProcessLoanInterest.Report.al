report 69016 "Process Loan Interest"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Loan Product Type"; "Loan Product Type")
        {
            RequestFilterFields = Code;
            column(Code_LoanProductType; "Loan Product Type".Code)
            {
            }

            trigger OnAfterGetRecord()
            begin

                AssignMatrix.RESET;
                AssignMatrix.SETRANGE(AssignMatrix."Payroll Period",DateSpecified);
                //AssignMatrix.SETRANGE(AssignMatrix.Code,"Loan Product Type"."Deduction Code","Loan Product Type"."Interest Deduction Code");
                AssignMatrix.SETRANGE(AssignMatrix.Code,"Loan Product Type"."Deduction Code");
                IF Emp<>'' THEN
                  AssignMatrix.SETRANGE(AssignMatrix."Employee No",Emp);
                IF AssignMatrix.FIND('-') THEN BEGIN
                  REPEAT
                  IF AssignMatrix."Opening Balance"<>0 THEN BEGIN
                //MESSAGE('%1',AssignMatrix."Opening Balance");
                //Insert Interest Recovery
                AssignMatrix2.INIT;
                AssignMatrix2.Code:="Loan Product Type"."Interest Deduction Code";
                AssignMatrix2."Employee No":=AssignMatrix."Employee No";
                AssignMatrix2.VALIDATE(AssignMatrix2."Employee No");
                AssignMatrix2."Pay Period":=AssignMatrix."Pay Period";
                AssignMatrix2.Type:=AssignMatrix2.Type::Deduction;
                AssignMatrix2."Reference No":="Loan Product Type"."Deduction Code";

                AssignMatrix2.VALIDATE(Code);

                AssignMatrix2.Amount:=AssignMatrix."Opening Balance"*"Loan Product Type"."Interest Rate"/100;
                AssignMatrix2.VALIDATE(Amount);

                //MESSAGE('%1',AssignMatrix.Amount);
                AssignMatrix2."Loan Repay":=TRUE;
                AssignMatrix2."Loan Product Type":="Loan Product Type".Code;
                //AssignMatrix2."Loan No":="Loan Repayment Schedule"."Loan No.";
                AssignMatrix2.Interest:=TRUE;
                IF NOT AssignMatrix2.GET(AssignMatrix2."Employee No",AssignMatrix2.Type,AssignMatrix2.Code,
                  AssignMatrix2."Payroll Period",AssignMatrix2."Reference No") THEN
                AssignMatrix2.INSERT;


                    END;

                UNTIL AssignMatrix.NEXT=0;
                  END ELSE
                  ERROR('The interest for the period %1',DateSpecified,'Exists');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                group(Control1000000001)
                {
                    field("Payroll Period"; DateSpecified)
                    {
                        Caption = 'Payroll Period';
                        TableRelation = "Payroll PeriodX";
                    }
                    field("Employee No"; Emp)
                    {
                        TableRelation = Employee;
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
            LayoutFile = './src/Report/Layouts/ProcessLoanInterest.rdlc';
        }
    }

    var
        DateSpecified: Date;
        AssignMatrix2: Record "Assignment Matrix-X";
        AssignMatrix: Record "Assignment Matrix-X";
        Emp: Code[20];
}
