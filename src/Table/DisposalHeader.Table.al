table 70047 "Disposal Header"
{
    LookupPageId = "Disposal List";
    DrillDownPageId = "Disposal List";

    fields
    {
        field(1; No; Code[20])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF No<>'' THEN
                  BEGIN
                    SalessSetup.TESTFIELD("Disposal No.");
                    NoMgt.TestManual(SalessSetup."Disposal No.");
                     "No Series":=''
                    END;
            end;
        }
        field(2; Title; Text[100])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Title:=LOWERCASE(Title);
            end;
        }
        field(3; Date; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Closing Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Approved';
            OptionMembers = Open,"Pending Approval",Approved;
        }
        field(7; "Created By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Rejected By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Rejected Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "No Series"; Code[20])
        {
            TableRelation = "No. Series";
            DataClassification = ToBeClassified;
        }
        field(12; "Reason For Disposal"; Text[30])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                "Reason For Disposal":=UPPERCASE("Reason For Disposal");
            end;
        }
        field(13; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(1), Blocked = const(false), "Dimension Value Type" = const(Standard));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,1';
        }
        field(14; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2), Blocked = const(false));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,2';
        }
        field(15; "Select Customer"; Code[20])
        {
            TableRelation = Customer;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF xRec."Select Customer"<>Rec."Select Customer" THEN
                  BEGIN
                  "Customer Name":='';
                    END;
                IF Customer.GET("Select Customer") THEN
                  "Customer Name":=Customer.Name;
            end;
        }
        field(16; "Customer Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(17; "Sales Order Created"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Disposal Plan"; Code[20])
        {
            TableRelation = "Annual Disposal plan Header".No;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        NoMgt: Codeunit "No. Series";
        SalessSetup: Record "Sales & Receivables Setup";
        DisposalLines: Record "Disposal Lines";
        Customer: Record Customer;

    procedure FnCheckLines("DocumentNo.": Code[20]): Boolean
    var
        DisposalLines: Record "Disposal Lines";
    begin
        DisposalLines.RESET;
        DisposalLines.SETRANGE("Document No.","DocumentNo.");
        EXIT(DisposalLines.FINDFIRST);
    end;

    trigger OnInsert()
    begin
        IF No='' THEN BEGIN
        SalessSetup.GET;
        SalessSetup.TESTFIELD("Disposal No.");
        if No = '' then begin
            "No Series" := SalessSetup."Disposal No.";
            if NoMgt.AreRelated(SalessSetup."Disposal No.", xRec."No Series") then
                "No Series" := xRec."No Series";
            No := NoMgt.GetNextNo("No Series", 0D);
        end else
            NoMgt.TestManual(SalessSetup."Disposal No.");
        END;
        "No Series":=SalessSetup."Disposal No.";
        "Created By":=USERID;
        "Created Date":=TODAY;
    end;
}
