table 69017 "Balance adjustments"
{
    LookupPageId = "Scale Benefits";
    DrillDownPageId = "Scale Benefits";

    fields
    {
        field(1; "Employee Number"; Code[10])
        {
            TableRelation = Employee."No.";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF emp.GET("Employee Number") THEN
                Names:=emp."First Name"+' '+emp."Middle Name"+' '+emp."Last Name";
            end;
        }
        field(2; Names; Text[100])
        {
            Editable = false;
        }
        field(3; Code; Code[10])
        {
            TableRelation = DeductionsX.Code where(Block = const(false), "Show Balance" = const(true), "Insurance Code" = const(true), Shares = const(true));
            NotBlank = true;

            trigger OnValidate()
            begin
                IF deduct.GET(Code) THEN
                Description:=deduct.Description;
            end;
        }
        field(4; Description; Text[30])
        {
            Editable = false;
        }
        field(5; Amount; Decimal)
        {
            NotBlank = true;
        }
        field(6; "User ID"; Text[30])
        {
            NotBlank = true;
            Editable = false;
        }
        field(7; "Source Doc.No."; Text[30])
        {
        }
        field(8; "Payroll Date"; Date)
        {
            TableRelation = "Payroll PeriodX"."Starting Date";
            NotBlank = true;
        }
    }
    keys
    {
        key(Key1; "Payroll Date", "Employee Number", Code)
        {
            Clustered = true;
        }
        key(Key2; "Employee Number", Code)
        {
            SumIndexFields = Amount;
        }
    }

    var
        bal: Record "Loan Repayment Schedule";
        emp: Record Employee;
        deduct: Record DeductionsX;

    trigger OnInsert()
    begin
        "User ID":=USERID;
        bal.INIT;
        bal.SETRANGE(bal."Employee No.",Code);
         bal.SETRANGE(bal."Loan No.","Employee Number");
         IF bal.GET(Code) THEN
         BEGIN
         bal.DELETE;
         END
         ELSE
         bal."Employee No.":=Code;
         bal."Loan No.":="Employee Number";
         bal.INSERT;
    end;
}
