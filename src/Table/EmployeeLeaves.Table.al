table 69129 "Employee Leaves"
{
    LookupPageId = "Posted Leave Days";
    DrillDownPageId = "Posted Leave Days";

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = false;
        }
        field(2; "Leave Code"; Code[20])
        {
            TableRelation = "Leave Types".Code;
            NotBlank = true;

            trigger OnValidate()
            begin


                /*
                "Leave Types".RESET;
                "Leave Types".SETRANGE("Leave Types".Code,"Leave Code");
                IF "Leave Types".FIND('-') THEN BEGIN;
                IF "Leave Types".Gender <> "Leave Types".Gender::Both THEN BEGIN
                EmployeeRec.RESET;
                EmployeeRec.SETRANGE(EmployeeRec."No.","Employee No");
                IF "Leave Types".Gender = "Leave Types".Gender::Female THEN BEGIN
                IF EmployeeRec.Gender <> EmployeeRec.Gender::Female THEN BEGIN
                "Leave Code":='';
                Balance:=0;
                ERROR('%1','You cannot assign this employee this leave.');
                END;
                END
                ELSE
                Balance:="Leave Types".Days;
                END
                ELSE
                Balance:="Leave Types".Days;
                END;

                Balance:="Leave Types".Days;

                */
            end;
        }
        field(3; "Posting  Date"; Date)
        {
        }
        field(4; "No. Of Days"; Decimal)
        {

            trigger OnValidate()
            begin
                  TESTFIELD("Adjustment Type");
                IF "Adjustment Type"="Adjustment Type"::"Positive Adjustment" THEN BEGIN
                IF "No. Of Days"<=0 THEN
                ERROR('NO. OF DAYS MUST BE POSITIVE.PLEASE CHECK!!')
                END;

                IF "Adjustment Type"="Adjustment Type"::"Negative Adjustment" THEN BEGIN
                IF "No. Of Days">=0 THEN
                ERROR('NO. OF DAYS MUST BE NEGATIVE.PLEASE CHECK!!')
                END;
            end;
        }
        field(5; "Acrued Days"; Decimal)
        {
            Editable = false;
        }
        field(6; "Total Days Taken"; Decimal)
        {
            FieldClass = Normal;
        }
        field(7; "Entitlement"; Decimal)
        {
        }
        field(8; "Balance Brought Forward"; Decimal)
        {
        }
        field(9; "Recalled Days"; Decimal)
        {
            FieldClass = Normal;
        }
        field(10; "From Date"; Date)
        {
        }
        field(11; "To Date"; Date)
        {
        }
        field(12; "First Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."First Name" where("No." = field("Employee No")));
            Editable = false;
        }
        field(13; "Last Name"; Text[100])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Last Name" where("No." = field("Employee No")));
            Editable = false;
        }
        field(14; Description; Text[100])
        {
        }
        field(15; Posted; Boolean)
        {

            trigger OnValidate()
            begin
                  TESTFIELD("Adjustment Type");
                  TESTFIELD("No. Of Days");
                   IF "No. Of Days"=0 THEN

                ERROR('Input No. of Days');
            end;
        }
        field(16; "Adjustment Type"; Option)
        {
            OptionMembers = " ","Negative Adjustment","Positive Adjustment";
        }
        field(17; "Document No."; Code[20])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", "Leave Code", "Posting  Date")
        {
            SumIndexFields = "No. Of Days";
            Clustered = true;
        }
    }

    var
        "Leave Types": Record "Leave Types";
        EmployeeRec: Record Employee;
}
