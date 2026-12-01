table 56023 "Copyright Authors"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "Copyright Reg No"; Code[20])
        {
            TableRelation = "Copyright Registration Table"."No.";
        }
        field(3; "First Name"; Text[50])
        {
            Caption = ' First Name';

            trigger OnValidate()
            begin
                //IF (Surname = UPPERCASE(xRec."First Name")) OR (Surname = '') THEN
                //  Surname := "First Name";
                //"First Name":=UPPERCASE("First Name");
            end;
        }
        field(4; Surname; Code[50])
        {
            Caption = 'Surname';

            trigger OnValidate()
            begin
                //Surname:=UPPERCASE(Surname);
            end;
        }
        field(5; "Middle Name"; Text[50])
        {
            Caption = ' Middle Name';

            trigger OnValidate()
            begin
                //"Middle Name":=UPPERCASE("Middle Name");
            end;
        }
        field(6; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(7; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(9; Contact; Text[50])
        {
            Caption = 'Contact';
        }
        field(10; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(11; "ID. No."; Code[20])
        {
        }
        field(12; "P.I.N"; Code[11])
        {
        }
        field(13; "Pseudo Name"; Text[50])
        {
        }
        field(15; "Email Address"; Text[50])
        {
        }
        field(16; Type; Option)
        {
            OptionMembers = Applicant,Author,Agent,Publisher,Producer;
        }
        field(17; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'City';

            trigger OnValidate()
            begin
                PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(18; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(19; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(20; County; Text[30])
        {
            Caption = 'County';
        }
    }
    keys
    {
        key(Key1; "Copyright Reg No")
        {
            Clustered = true;
        }
        key(Key2; "Line No")
        {
        }
    }

    var
        objTrack: Record Tracks;
        PostCode: Record "Post Code";
}
