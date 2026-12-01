table 65000 "Research Center"
{
    Caption = 'Research Center';
    LookupPageId = "Research Center List";
    DrillDownPageId = "Research Center List";

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Name; Text[50])
        {
            Caption = 'Name';
        }
        field(3; Address; Text[50])
        {
            Caption = 'Address';
        }
        field(4; "Address 2"; Text[50])
        {
            Caption = 'Address 2';
        }
        field(5; City; Text[30])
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
        field(6; "Post Code"; Code[20])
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
        field(7; "Country/Region Code"; Code[10])
        {
            TableRelation = "Country/Region";
            Caption = 'Country/Region Code';
        }
        field(8; "Phone No."; Text[30])
        {
            ExtendedDatatype = PhoneNo;
            Caption = 'Phone No.';
        }
        field(9; "Fax No."; Text[30])
        {
            Caption = 'Fax No.';
        }
        field(10; "Name 2"; Text[50])
        {
            Caption = 'Name 2';
        }
        field(11; Contact; Text[50])
        {
            Caption = 'Contact';
        }
        field(12; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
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
            Caption = 'Location Code';
        }
        field(15; County; Text[30])
        {
            Caption = 'County';
            CaptionClass = '5,1,' + "Country/Region Code";
        }
        field(102; "E-Mail"; Text[80])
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
        field(103; "Home Page"; Text[90])
        {
            ExtendedDatatype = URL;
            Caption = 'Home Page';
        }
        field(5900; "Date Filter"; Date)
        {
            FieldClass = FlowFilter;
            Caption = 'Date Filter';
        }
        field(5901; "Contract Gain/Loss Amount"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Contract Gain/Loss Entry".Amount where("Responsibility Center" = field(Code), "Change Date" = field("Date Filter")));
            Caption = 'Contract Gain/Loss Amount';
            Editable = false;
            AutoFormatType = 1;
        }
        field(50000; "Research Center?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Center Director"; Code[50])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Employee.RESET;
                Employee.SETRANGE("No.","Center Director");
                IF Employee.FIND('-') THEN BEGIN
                   "Center Director Name":=Employee."First Name"+' '+Employee."Middle Name"+' '+Employee."Last Name";
                  END;
            end;
        }
        field(50002; Overview; Blob)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(50005; "Center Director Name"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(50006; "No. of Research Programs"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Research Center" = field(Code), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50007; "No. of Awarded GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Research Center" = field(Code), "Application Status" = const(Won), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50008; "No. of Lost Grant GFO"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Grant Funding Application" where("Research Center" = field(Code), "Application Status" = const(Lost), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50009; "No. of Ongoing RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Research Center" = field(Code), "Project Start Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50010; "No. of Completed RProjects"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count(Job where("Research Center" = field(Code), "Project End Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50011; "Total Amount Awarded(LCY)"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Grant Funding Application"."Awarded Grant Amount (LCY)" where("Research Center" = field(Code), "Application Status" = const(Won), "Document Date" = field("Date Filter")));
            Description = 'For Statistics';
        }
        field(50012; "No. of Assets"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Fixed Asset" where("Research Center" = field(Code)));
            Description = 'For Statistics';
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(Brick; Code, Name, "Location Code")
        {
        }
    }

    var
        PostCode: Record "Post Code";
        DimMgt: Codeunit DimensionManagement;
        DocTxt: Label 'Purchase Order';
        Employee: Record Employee;
        Text014: Label 'Before you can use Online Map, you must fill in the Online Map Setup window.\See Setting Up Online Map in Help.';

    procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    begin
        DimMgt.ValidateDimValueCode(FieldNumber,ShortcutDimCode);
        DimMgt.SaveDefaultDim(DATABASE::"Responsibility Center",Code,FieldNumber,ShortcutDimCode);
        MODIFY;
    end;

    procedure SetWorkDescription(NewWorkDescription: Text)
    var
        TempBlob: Record "Missing Table 99008535" temporary;
    begin
        CLEAR(Overview);
        IF NewWorkDescription = '' THEN
          EXIT;
        TempBlob.Blob := Overview;
        TempBlob.WriteAsText(NewWorkDescription,TEXTENCODING::Windows);
        Overview := TempBlob.Blob;
        MODIFY;
    end;

    procedure GetWorkDescription(): Text
    var
        TempBlob: Record "Missing Table 99008535" temporary;
        CR: Text[1];
    begin
        CALCFIELDS(Overview);
        IF NOT Overview.HASVALUE THEN
          EXIT('');
        CR[1] := 10;
        TempBlob.Blob := Overview;
        EXIT(TempBlob.ReadAsText(CR,TEXTENCODING::Windows));
    end;

    procedure DisplayMap()
    var
        MapPoint: Record "Online Map Setup";
        MapMgt: Codeunit "Online Map Management";
    begin
        IF MapPoint.FINDFIRST THEN
          MapMgt.MakeSelection(DATABASE::"Research Center",GETPOSITION)
        ELSE
          MESSAGE(Text014);
    end;

    trigger OnDelete()
    begin
        DimMgt.DeleteDefaultDim(DATABASE::"Responsibility Center",Code);
    end;
}
