table 69002 "Loans transactionsX"
{

    fields
    {
        field(1; Code; Code[10])
        {
            TableRelation = DeductionsX where(Loan = const(true));
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Deductions.GET(Code) THEN
                BEGIN
                Name:=Deductions.Description;
                "Maximum limit":=Deductions."Maximum Amount";
                "Repayment Grace period":=Deductions."Grace period";
                "Repayment Period":=Deductions."Repayment Period";
                END;
                  IF EmpRec.GET(Employee) THEN
                    "Debtor Code":=EmpRec."Debtor Code";
            end;
        }
        field(2; Name; Text[30])
        {
        }
        field(3; Employee; Code[20])
        {
            TableRelation = Employee;
        }
        field(4; "Maximum limit"; Decimal)
        {
        }
        field(5; "Loan Amount"; Decimal)
        {
        }
        field(6; "Repayment Grace period"; DateFormula)
        {
        }
        field(7; "Repayment Period"; DateFormula)
        {
        }
        field(8; "Outstanding Amount"; Decimal)
        {
        }
        field(9; "Amount Paid"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X".Amount where("Employee No" = field(Employee), Type = const(Deduction), Code = field(Code), "Payroll Period" = field("Date Filter")));
        }
        field(10; "Period Repayments"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Period Repayments"<>0 THEN
                BEGIN
                "No. of Repayments Period":=ROUND("Loan Amount"/"Period Repayments",1);

                END;
            end;
        }
        field(11; "Repayment Begin Date"; Date)
        {
        }
        field(12; "Repayment End Date"; Date)
        {
        }
        field(13; "Loan Date"; Date)
        {

            trigger OnValidate()
            begin
                "Repayment Begin Date":=CALCDATE("Repayment Grace period","Loan Date");
                "Repayment End Date":=CALCDATE("Repayment Period","Repayment Begin Date");
            end;
        }
        field(14; "No. of Repayments Period"; Integer)
        {
            InitValue = 1;

            trigger OnValidate()
            begin
                IF "No. of Repayments Period"<>0 THEN
                "Period Repayments":="Loan Amount"/"No. of Repayments Period";
                "Period Repayments":=ROUND("Period Repayments",1,'>');
            end;
        }
        field(15; "Interest Rate"; Decimal)
        {
        }
        field(16; "Opening Balance"; Decimal)
        {
        }
        field(17; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll PeriodX";
        }
        field(18; "Interest Type"; Option)
        {
            OptionMembers = Compound,Simple,"Simple Reducing Balance";
        }
        field(19; "Interest Repaid to Date"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Interest Amount" where("Employee No" = field(Employee), Type = const(Deduction), Code = field(Code), "Payroll Period" = field(upperlimit("Date Filter"))));
        }
        field(20; "Cumm. Period Repayments"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Period Repayment" where("Employee No" = field(Employee), Type = const(Deduction), Code = field(Code), "Payroll Period" = field("Date Filter")));
        }
        field(21; "Bal Account Type"; Option)
        {
            OptionMembers = "G/L Account",Customer,Vendor,"Bank Account","Fixed Asset";
        }
        field(22; "Bal Account No"; Code[10])
        {
            TableRelation = if ("Bal Account Type" = const("G/L Account")) "G/L Account" else if ("Bal Account Type" = const("Bank Account")) "Bank Account";
        }
        field(23; "Interest Account"; Code[10])
        {
            TableRelation = "G/L Account";
        }
        field(24; "Debt Updated"; Boolean)
        {
        }
        field(25; "Debtor Code"; Code[10])
        {
            TableRelation = Customer;
        }
        field(26; "External Interest Rate"; Decimal)
        {
        }
        field(27; "Cumm. Period Repayments1"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Assignment Matrix-X"."Period Repayment" where("Employee No" = field(Employee), Type = const(Deduction), Code = field(Code), "Payroll Period" = field("Date Filter"), Closed = const(true)));
        }
    }
    keys
    {
        key(Key1; Code, Employee)
        {
            SumIndexFields = "Loan Amount";
            Clustered = true;
        }
    }

    var
        Deductions: Record DeductionsX;
        EmpRec: Record Employee;

    trigger OnDelete()
    begin
        IF "Amount Paid"<>0 THEN
        ERROR('Cannot delete a loan with repayments');
    end;
}
