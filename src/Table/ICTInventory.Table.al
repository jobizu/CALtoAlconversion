table 56060 "ICT Inventory"
{
    LookupPageId = "ICT Inventory List";
    DrillDownPageId = "ICT Inventory List";

    fields
    {
        field(1; Code; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Sub-Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Hardware,Software';
            OptionMembers = Hardware,Software;
        }
        field(4; "Sub Type No."; Code[10])
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Sub-Type"="Sub-Type"::Software THEN BEGIN
                  FixedAssets.RESET;
                  FixedAssets.SETRANGE("No.","Sub Type No.");
                  IF FixedAssets.FINDSET THEN
                  "Sub Type Description":=FixedAssets.Description;
                  Description:=FixedAssets.Description;
                  "Location Code":=FixedAssets."Location Code";
                  "Serial No.":=FixedAssets."Serial No.";
                  "Warranty Date":=FixedAssets."Warranty Date";
                  "Maintenance Vendor No.":=FixedAssets."Maintenance Vendor No.";
                  "Under Maintenance":=FixedAssets."Under Maintenance";
                  "FA Class Code":=FixedAssets."FA Class Code";
                  "FA Subclass Code":=FixedAssets."FA Subclass Code";
                  Insured:=FixedAssets.Insured;
                  "Current Assigned Division/Unit":=FixedAssets."Research Center";
                  "Current Assigned Employee":=FixedAssets."Responsible Employee";
                  //"Acquisition Cost":=FixedAssets.

                  END;
                IF "Sub-Type"="Sub-Type"::Hardware THEN BEGIN
                  Items.RESET;
                  Items.SETRANGE("No.","Sub Type No.");
                  IF Items.FINDSET THEN
                  "Sub Type Description":=Items.Description;
                  Description:=Items.Description;
                  END;
                IF "Sub-Type"="Sub-Type"::"2" THEN BEGIN
                  Resources.RESET;
                  Resources.SETRANGE("No.","Sub Type No.");
                  IF Resources.FINDSET THEN
                  "Sub Type Description":=Resources.Name;
                  Description:=Resources.Name;
                  END;
            end;
        }
        field(5; "Location Code"; Code[10])
        {
            TableRelation = Location.Code;
            DataClassification = ToBeClassified;
        }
        field(6; "ICT Asset Category"; Code[30])
        {
            TableRelation = "ICT Asset Category".Code;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ICTAssetCategory.RESET;
                ICTAssetCategory.SETRANGE(Code,"ICT Asset Category");
                IF ICTAssetCategory.FINDSET THEN
                  "FA Class Code":=ICTAssetCategory."FA Class Code";
                "FA Subclass Code":=ICTAssetCategory."FA SubClass";
            end;
        }
        field(7; "Serial No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Warranty Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Maintenance Vendor No."; Code[10])
        {
            TableRelation = Vendor."No.";
            DataClassification = ToBeClassified;
        }
        field(10; "Under Maintenance"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Sub Type Description"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "FA Class Code"; Code[10])
        {
            TableRelation = "FA Class".Code;
            DataClassification = ToBeClassified;
        }
        field(13; "FA Subclass Code"; Code[10])
        {
            TableRelation = "FA Subclass".Code where("FA Class Code" = field("FA Class Code"));
            DataClassification = ToBeClassified;
        }
        field(14; Insured; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Current Assigned Employee"; Code[10])
        {
            TableRelation = Employee."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*IF Resources.GE) THEN;
                "Employee Name":=Resources.Name;*/
            end;
        }
        field(16; "Current Assigned Division/Unit"; Code[10])
        {
            TableRelation = "Responsibility Center".Code where("Operating Unit Type" = const(Department));
            DataClassification = ToBeClassified;
        }
        field(17; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(18; "Acquisition Cost"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; "No Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(20; "No. of Issues Raised"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("ICT Helpdesk" where("ICT Inventory" = field(Code), Status = filter(<> Open)));
        }
        field(21; "Expiry Date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF "Has Expiry Date"=FALSE THEN
                  ERROR('Ensure Track Expiry Date field has been Ticked');
            end;
        }
        field(22; "Has Expiry Date"; Boolean)
        {
            DataClassification = ToBeClassified;
            Caption = 'Track Expiry Date';
        }
        field(23; "RAM (GB)"; Code[30])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const(" "));
            DataClassification = ToBeClassified;
        }
        field(24; Processor; Code[30])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const(RAM));
            DataClassification = ToBeClassified;
        }
        field(25; "Hard Disk (GB)"; Code[30])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const(Processor));
            DataClassification = ToBeClassified;
        }
        field(26; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Open,Leased,Issued';
            OptionMembers = " ",Open,Leased,Issued;
        }
        field(27; Category; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Hardware,Software';
            OptionMembers = Hardware,Software;
        }
        field(28; Model; Text[100])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const(Model));
            DataClassification = ToBeClassified;
        }
        field(29; Manufacturer; Code[10])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const(Manufacturer));
            DataClassification = ToBeClassified;
            Caption = 'System Manufacturer';
        }
        field(30; "Employee Name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Leasing/Issuing"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Leasing,Issuing';
            OptionMembers = Leasing,Issuing;
        }
        field(32; "Shared Inventory"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Hard Disk Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,HDD,SSD';
            OptionMembers = " ",HDD,SSD;
        }
        field(34; "Operating System"; Text[35])
        {
            TableRelation = "Computer Specifications".Code where("Specs type" = const("Operating System"));
            DataClassification = ToBeClassified;
        }
        field(35; "Tag No."; Text[30])
        {
            DataClassification = ToBeClassified;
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
        NoSeriesMgt: Codeunit "No. Series";
        ICT: Record "ICT Helpdesk Global Parameters";
        Resources: Record Resource;
        FixedAssets: Record "Fixed Asset";
        Items: Record Item;
        ICTAssetCategory: Record "ICT Asset Category";

    trigger OnInsert()
    begin
        IF Code = '' THEN BEGIN
         ICT.GET;
         ICT.TESTFIELD(ICT."ICT Inventory Nos");
         if Code = '' then begin
             "No Series" := ICT."ICT Inventory Nos";
             if NoSeriesMgt.AreRelated(ICT."ICT Inventory Nos", xRec."No Series") then
                 "No Series" := xRec."No Series";
             Code := NoSeriesMgt.GetNextNo("No Series", 0D);
         end else
             NoSeriesMgt.TestManual(ICT."ICT Inventory Nos");
        END;
    end;
}
