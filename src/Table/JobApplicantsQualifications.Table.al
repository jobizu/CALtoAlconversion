table 56905 "Job Applicants Qualifications"
{
    DataCaptionFields = "Employee No.";
    Caption = 'HR Applicant Qualifications';
    // BC29: Page 'Missing Page 39003960' is missing
    // LookupPageId = "Missing Page 39003960";
    // BC29: Page 'Missing Page 39003960' is missing
    // DrillDownPageId = "Missing Page 39003960";

    fields
    {
        field(1; "Id No"; Code[10])
        {
            TableRelation = "Hr Jobs Applicants"."ID Number";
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
            TableRelation = "HR Models".Code where(Type = filter("Qualification Type"));
            NotBlank = false;
        }
        field(15; "Qualification Code"; Text[200])
        {
            TableRelation = Qualification.Code;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Qualification.GET("Qualification Code") THEN
                  "Qualification Description":= Qualification.Description;
                //IF HRQualifications.GET("Qualification Type","Qualification Code") THEN
                //"Qualification Description":=HRQualifications.Description;
            end;
        }
        field(16; "Score ID"; Decimal)
        {
        }
        field(17; id; Integer)
        {
            AutoIncrement = true;
        }
    }
    keys
    {
        key(Key1; id)
        {
            Clustered = true;
        }
    }

    var
        HRQualifications: Record "Employee Qualification";
        Applicant: Record "Job Position Applications";
        Position: Code[20];
        JobReq: Record "Job Requirementx";
        Qualification: Record Qualification;
}
