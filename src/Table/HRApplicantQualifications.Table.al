table 69236 "HR Applicant Qualifications"
{
    DataCaptionFields = "Employee No.";
    Caption = 'HR Applicant Qualifications';
    // BC29: Page 'Missing Page 53960' is missing
    // LookupPageId = "Missing Page 53960";
    // BC29: Page 'Missing Page 53960' is missing
    // DrillDownPageId = "Missing Page 53960";

    fields
    {
        field(1; "Application No"; Code[10])
        {
            TableRelation = "HR Job Applications"."Application No";
            Caption = 'Application No';
        }
        field(2; "Employee No."; Code[20])
        {
            Caption = 'Employee No.';
            NotBlank = true;
        }
        field(3; "Qualification Description"; Code[80])
        {
            Caption = 'Qualification Description';
            NotBlank = true;

            trigger OnValidate()
            begin
                /*
                Qualifications.RESET;
                Qualifications.SETRANGE(Qualifications.Code,"Qualification Description");
                IF Qualifications.FIND('-') THEN
                "Qualification Code":=Qualifications.Description;
                */
            end;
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
        field(7; Description; Text[30])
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
        field(13; "Expiration Date"; Date)
        {
            Caption = 'Expiration Date';
        }
        field(14; "Qualification Type"; Code[20])
        {
            TableRelation = "HR Lookup Values".Code where(Type = filter("Qualification Type"));
            NotBlank = false;
        }
        field(15; "Qualification Code"; Text[200])
        {
            TableRelation = "HR Job Qualifications".Code where("Qualification Type" = field("Qualification Type"));
            NotBlank = true;

            trigger OnValidate()
            begin
                IF HRQualifications.GET("Qualification Type","Qualification Code") THEN
                "Qualification Description":=HRQualifications.Description;
            end;
        }
        field(16; "Score ID"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "Application No", "Qualification Type", "Qualification Code")
        {
            Clustered = true;
        }
    }

    var
        HRQualifications: Record "HR Job Qualifications";
        Applicant: Record "HR Job Applications";
        Position: Code[20];
        JobReq: Record "HR Job Requirements";
}
