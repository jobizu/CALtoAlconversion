report 69010 "Update Loan Recovery"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Loan Repayment Schedule"; "Loan Repayment Schedule")
        {
            RequestFilterFields = "Repayment Date", "Loan Product Type", "Employee No.";

            trigger OnAfterGetRecord()
            begin

                IF ("Loan Repayment Schedule"."Principal Repayment"+"Loan Repayment Schedule"."Monthly Interest")<>
                "Loan Repayment Schedule"."Monthly Repayment" THEN BEGIN
                "Loan Repayment Schedule"."Monthly Repayment":="Loan Repayment Schedule"."Principal Repayment"+
                "Loan Repayment Schedule"."Monthly Interest";
                "Loan Repayment Schedule".MODIFY;
                END;


                /*
                LoanProd.GET("Loan Repayment Schedule"."Loan Product Type");
                LoanProd.TESTFIELD(LoanProd."Deduction Code");
                LoanProd.TESTFIELD(LoanProd."Interest Deduction Code");

                //Insert Principal Recovery
                AssignMatrix2.INIT;
                AssignMatrix2."Employee No":="Loan Repayment Schedule"."Employee No.";
                AssignMatrix2.VALIDATE(AssignMatrix2."Employee No");
                AssignMatrix2.Type:=AssignMatrix2.Type::Deduction;
                AssignMatrix2.Code:=LoanProd."Deduction Code";

                AssignMatrix2.VALIDATE(Code);

                AssignMatrix2.Amount:="Loan Repayment Schedule"."Principal Repayment";
                AssignMatrix2.VALIDATE(Amount);
                AssignMatrix2."Opening Balance":="Loan Repayment Schedule"."Balance B/F";
                AssignMatrix2."Closing Balance":="Loan Repayment Schedule"."Balance C/F";
                AssignMatrix2."Loan Repay":=TRUE;
                AssignMatrix2."Loan Product Type":="Loan Repayment Schedule"."Loan Product Type";
                AssignMatrix2."Loan No":="Loan Repayment Schedule"."Loan No.";
                AssignMatrix2.INSERT;

                //Insert Interest Recovery
                AssignMatrix2.INIT;
                AssignMatrix2."Employee No":="Loan Repayment Schedule"."Employee No.";
                AssignMatrix2.VALIDATE(AssignMatrix2."Employee No");
                AssignMatrix2.Type:=AssignMatrix2.Type::Deduction;
                AssignMatrix2.Code:=LoanProd."Interest Deduction Code";

                AssignMatrix2.VALIDATE(Code);

                AssignMatrix2.Amount:="Loan Repayment Schedule"."Monthly Interest";
                AssignMatrix2.VALIDATE(Amount);
                AssignMatrix2."Loan Repay":=TRUE;
                AssignMatrix2."Loan Product Type":="Loan Repayment Schedule"."Loan Product Type";
                AssignMatrix2."Loan No":="Loan Repayment Schedule"."Loan No.";
                AssignMatrix2.Interest:=TRUE;

                AssignMatrix2.INSERT;

                 */
                //END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/UpdateLoanRecovery.rdlc';
        }
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        AssignMatrix: Record "Assignment Matrix-X";
        AssignMatrix2: Record "Assignment Matrix-X";
        LoanProd: Record "Loan Product Type";
        Emp: Record Employee;
        EmpPostingGrp: Record "Employee Posting GroupX";
        PayPeriod: Record "Payroll PeriodX";
        EmployeeReg: Record "Employee Absence";
}
