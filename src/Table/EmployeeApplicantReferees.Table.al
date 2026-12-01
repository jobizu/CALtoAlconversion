table 69654 "Employee_Applicant Referees"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Employee,Job Applicant';
            OptionMembers = Employee,"Job Applicant";
        }
        field(2; "No."; Code[30])
        {
            TableRelation = "Job Applications";
            DataClassification = ToBeClassified;
        }
        field(3; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; "Rererence Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Previous Employer,Current Employer,Other Referee';
            OptionMembers = "Previous Employer","Current Employer","Other Referee";
        }
        field(5; Name; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Designation/Title"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(7; Institution; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(8; Address; Text[100])
        {
            Caption = 'Address';
        }
        field(9; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(10; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",City,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",City,"Country/Region Code");
            end;
        }
        field(11; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",City,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;

            trigger OnLookup()
            begin
                PostCode.LookupPostCode(City,"Post Code",City,"Country/Region Code");
            end;
        }
        field(12; "Country/Region Code"; Code[30])
        {
            TableRelation = "Country/Region";
            Caption = 'County';
        }
        field(13; "Phone No."; Text[15])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(14; "E-Mail"; Text[70])
        {
            ExtendedDatatype = EMail;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(15; "Years Known"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(16; Relationship; Text[50])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        PostCode: Record "Post Code";
}
