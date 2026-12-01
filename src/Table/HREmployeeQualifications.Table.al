table 69234 "HR Employee Qualifications"
{
    DataCaptionFields = "Employee No.";
    Caption = 'Employee Qualification';
    LookupPageId = "Employee Qualifications";
    DrillDownPageId = "Qualified Employees";

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = Employee."No.";
            Caption = 'Employee No.';
            NotBlank = true;
        }
        field(2; "Line No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Line No.';
        }
        field(4; "From Date"; Date)
        {
            Caption = 'From Date';
        }
        field(5; "To Date"; Date)
        {
            Caption = 'To Date';
        }
        field(6; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = ' ,Internal,External,Previous Position';
            OptionMembers = " ","Internal",External,"Previous Position";
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "Institution/Company"; Text[30])
        {
            Caption = 'Institution/Company';
        }
        field(9; Cost; Decimal)
        {
            Caption = 'Cost';
            AutoFormatType = 1;
        }
        field(10; "Course Grade"; Text[30])
        {
            Caption = 'Course Grade';
        }
        field(11; "Employee Status"; Option)
        {
            Caption = 'Employee Status';
            OptionCaption = 'Active,Inactive,Terminated';
            OptionMembers = Active,Inactive,Terminated;
            Editable = false;
        }
        field(12; Comment; Boolean)
        {
            FieldClass = FlowField;
            CalcFormula = exist("Human Resource Comment Line" where("Table Name" = const("Employee Qualification"), "No." = field("Employee No."), "Table Line No." = field("Line No.")));
            Caption = 'Comment';
            Editable = false;
        }
        field(13; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(14; "Qualification Type"; Code[20])
        {
            TableRelation = "HR Lookup Values".Code where(Type = filter("Qualification Type"));
            NotBlank = false;
        }
        field(15; "Qualification Code"; Code[30])
        {
            TableRelation = "HR Job Qualifications".Code where("Qualification Type" = field("Qualification Type"));
            NotBlank = true;
            Editable = true;

            trigger OnValidate()
            begin
                /*.SETFILTER(Requirments."Qualification Type","Qualification Type");
                Requirments.SETFILTER(Requirments.Code,"Qualification Code");
                IF Requirments.FIND('-') THEN
                 Qualification := Requirments.Description; */


                IF HRQualifications.GET("Qualification Type","Qualification Code") THEN
                "Qualification Description":=HRQualifications.Description;
            end;
        }
        field(16; "Qualification Description"; Text[100])
        {
        }
        field(50000; "Course of Study"; Text[70])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        Text000: Label 'You cannot delete employee qualification information if there are comments associated with it.';
        HRLookupValues: Record "HR Lookup Values";
        Employee: Record Employee;
        HRQualifications: Record "HR Job Qualifications";

    trigger OnInsert()
    begin
        Employee.GET("Employee No.");
        "Employee Status" := Employee.Status;
    end;

    trigger OnDelete()
    begin
        IF Comment THEN
          ERROR(Text000);
    end;
}
