table 65005 "Research Program"
{
    Caption = 'Research Program';
    LookupPageId = "Research Program List";
    DrillDownPageId = "Research Program List";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Name';
        }
        field(3; Address; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Address';
        }
        field(4; "Address 2"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Address 2';
        }
        field(5; City; Text[30])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code".City else if ("Country/Region Code" = filter(<> '')) "Post Code".City where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'City';

            trigger OnValidate()
            begin
                //PostCode.ValidateCity(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(6; "Post Code"; Code[20])
        {
            TableRelation = if ("Country/Region Code" = const('')) "Post Code" else if ("Country/Region Code" = filter(<> '')) "Post Code" where("Country/Region Code" = field("Country/Region Code"));
            ValidateTableRelation = false;
            TestTableRelation = false;
            DataClassification = ToBeClassified;
            Caption = 'Post Code';

            trigger OnValidate()
            begin
                //PostCode.ValidatePostCode(City,"Post Code",County,"Country/Region Code",(CurrFieldNo <> 0) AND GUIALLOWED);
            end;
        }
        field(7; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            DataClassification = ToBeClassified;
            Caption = 'Country/Region Code';
        }
        field(8; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            DataClassification = ToBeClassified;
            Caption = 'Phone No.';
        }
        field(9; "Fax No."; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'Fax No.';
        }
        field(10; "Name 2"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Name 2';
        }
        field(11; Contact; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Contact';
        }
        field(12; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 1 Code';
            CaptionClass = '1,1,1';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(1,"Global Dimension 1 Code");
            end;
        }
        field(13; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            DataClassification = ToBeClassified;
            Caption = 'Global Dimension 2 Code';
            CaptionClass = '1,1,2';

            trigger OnValidate()
            begin
                //ValidateShortcutDimCode(2,"Global Dimension 2 Code");
            end;
        }
        field(14; "Location Code"; Code[10])
        {
            TableRelation = Location where("Use As In-Transit" = const(false));
            DataClassification = ToBeClassified;
            Caption = 'Location Code';
        }
        field(15; County; Text[30])
        {
            DataClassification = ToBeClassified;
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(102; "E-Mail"; Text[80])
        {
            ExtendedDatatype = EMail;
            DataClassification = ToBeClassified;
            Caption = 'Email';

            trigger OnValidate()
            var
                MailManagement: Codeunit "Mail Management";
            begin
                //MailManagement.ValidateEmailAddressField("E-Mail");
            end;
        }
        field(103; "Home Page"; Text[90])
        {
            ExtendedDatatype = URL;
            DataClassification = ToBeClassified;
            Caption = 'Home Page';
        }
        field(104; "Program Overview"; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(105; "Program Director"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Employee.RESET;
                Employee.SETRANGE("No.","Program Director");
                IF Employee.FIND('-') THEN BEGIN
                  "Program Director Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                  END;
            end;
        }
        field(106; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(107; "Program Director Name"; Text[200])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
        }
        field(50006; "No. of Project Areas"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Research Project Area" where(Code = field(Code)));
            Description = 'For Statistics';
        }
        field(50007; "No. of Awarded GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Primary Research Program ID" = field(Code), "Application Status" = const(Won), "Document Date" = field("Date filter")));
            Description = 'For Statistics';
        }
        field(50008; "No. of Lost Grant GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Primary Research Program ID" = field(Code), "Application Status" = const(Lost), "Document Date" = field("Date filter")));
            Description = 'For Statistics';
        }
        field(50009; "No. of Ongoing RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Research Program" = field(Code), Status = filter(Planning | Quote | Open), "Starting Date" = field("Date filter"), "Document Type" = const(Project)));
            Description = 'For Statistics';
        }
        field(50010; "No. of Completed RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Research Program" = field(Code), Status = filter(Completed), "Ending Date" = field("Date filter"), "Document Type" = const(Project)));
            Description = 'For Statistics';
        }
        field(50011; "Total Amount Awarded(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Grant Funding Application"."Awarded Grant Amount (LCY)" where("Primary Research Program ID" = field(Code), "Document Date" = field("Date filter")));
            Description = 'For Statistics';
        }
        field(50012; "Date filter"; Date)
        {
            FieldClass = FlowFilter;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        PostCode: Record "Post Code";
        DimMgt: Codeunit DimensionManagement;
        Employee: Record Employee;

    procedure SetWorkDescription(NewWorkDescription: Text)
    var
        TempBlob: Record "Missing Table 99008535" temporary;
    begin
        CLEAR("Program Overview");
        IF NewWorkDescription = '' THEN
          EXIT;
        TempBlob.Blob := "Program Overview";
        TempBlob.WriteAsText(NewWorkDescription,TEXTENCODING::Windows);
        "Program Overview" := TempBlob.Blob;
        MODIFY;
    end;

    procedure GetWorkDescription(): Text
    var
        TempBlob: Record "Missing Table 99008535" temporary;
        CR: Text[1];
    begin
        CALCFIELDS("Program Overview");
        IF NOT "Program Overview".HASVALUE THEN
          EXIT('');
        CR[1] := 10;
        TempBlob.Blob := "Program Overview";
        EXIT(TempBlob.ReadAsText(CR,TEXTENCODING::Windows));
    end;
}
