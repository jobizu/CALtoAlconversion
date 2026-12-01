table 69003 "Employee Bank AccountX"
{
    LookupPageId = "Employee Bank List";
    DrillDownPageId = "Employee Bank List";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = Employee;
            NotBlank = true;
        }
        field(2; Code; Code[10])
        {
            NotBlank = true;
        }
        field(3; "Bank Name"; Text[100])
        {
        }
        field(5; "Branch Name"; Text[100])
        {
        }
        field(6; Address; Text[30])
        {
        }
        field(7; "Address 2"; Text[30])
        {
        }
        field(8; City; Text[30])
        {
        }
        field(9; "Post Code"; Code[20])
        {
            TableRelation = "Post Code";
            ValidateTableRelation = false;
            TestTableRelation = false;

            trigger OnValidate()
            begin
                IF PostCode.GET("Post Code") THEN
                  City := PostCode.City;
            end;
        }
        field(10; Contact; Text[30])
        {
        }
        field(11; "Phone No."; Text[30])
        {
        }
        field(12; "Telex No."; Text[20])
        {
        }
        field(13; "Bank Branch No."; Text[20])
        {
            NotBlank = false;
        }
        field(14; "Bank Account No."; Text[30])
        {
        }
        field(15; "Transit No."; Text[20])
        {
        }
        field(16; "Currency Code"; Code[10])
        {
            TableRelation = Currency;
        }
        field(17; "Country Code"; Code[10])
        {
            TableRelation = "Country/Region";
        }
        field(18; County; Text[30])
        {
        }
        field(19; "Fax No."; Text[30])
        {
        }
        field(20; "Telex Answer Back"; Text[20])
        {
        }
        field(21; "Language Code"; Code[10])
        {
            TableRelation = Language;
        }
        field(22; "E-Mail"; Text[80])
        {
        }
        field(23; "Home Page"; Text[80])
        {
        }
        field(24; "Pay Period Filter"; Date)
        {
            FieldClass = FlowFilter;
            TableRelation = "Payroll PeriodX";
        }
        field(25; Agent; Boolean)
        {
        }
        field(26; "No.Of Employees"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where("Employee's Bank" = field(Code), "Bank Branch" = field("Bank Branch No.")));
            Editable = false;
        }
        field(27; "No.Of Employees-Guards"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where("Employee's Bank" = field(Code), "Bank Branch" = field("Bank Branch No."), "Payroll Group" = const(Guards)));
            Editable = false;
        }
        field(28; "No.Of Employees-Admin"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Employee where("Employee's Bank" = field(Code), "Bank Branch" = field("Bank Branch No."), "Payroll Group" = const(Admin)));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; Code, "Bank Branch No.", "Branch Name", "Bank Name")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DROPDOWN; Code, "Bank Branch No.", "Bank Name", "Branch Name")
        {
        }
    }

    var
        PostCode: Record "Post Code";
}
