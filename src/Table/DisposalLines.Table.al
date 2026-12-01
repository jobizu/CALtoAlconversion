table 70048 "Disposal Lines"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Fixed Asset/Item No."; Code[20])
        {
            TableRelation = if (Type = const(Item)) Item else if (Type = const("Fixed Asset")) "Fixed Asset";
            DataClassification = ToBeClassified;
        }
        field(4; "FA Name"; Text[30])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Location; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(1));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,1';
        }
        field(7; "Global Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = filter(2));
            DataClassification = ToBeClassified;
            CaptionClass = '1,1,2';
        }
        field(8; "Disposal Plan"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Disposal Item No"; Integer)
        {
            TableRelation = "Disposal Plan Lines"."Line No." where("Disposal header" = field("Disposal Plan"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                 DisposalPlan.RESET;
                  DisposalPlan.SETRANGE(DisposalPlan."Line No.","Disposal Item No");
                 IF DisposalPlan.FIND('-') THEN BEGIN
                 IF DisposalPlan.Type=DisposalPlan.Type::Item THEN BEGIN
                   Type:=Type::Item;
                   "Fixed Asset/Item No.":=DisposalPlan."Item No.";
                 END;
                 IF DisposalPlan.Type=DisposalPlan.Type::"Fixed Asset" THEN BEGIN
                  Type:=Type::"Fixed Asset";
                  "Fixed Asset/Item No.":=DisposalPlan."Item No.";
                  FixedAsset.GET("Fixed Asset/Item No.");
                "FA Name":=FixedAsset.Description;
                 Location:=FixedAsset."Location Code";
                 END;

                    "Description of Item":=DisposalPlan."Description of Item";
                   "Unit of Issue":=DisposalPlan."Unit of Issue";
                   "Estimated current value":=DisposalPlan."Estimated current value";
                   Quantity:=DisposalPlan.Quantity;
                   "Disposal Type":=DisposalPlan."Disposal Type";
                 END;
            end;
        }
        field(10; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Fixed Asset,Item';
            OptionMembers = "Fixed Asset",Item;
            Editable = false;
        }
        field(11; "Unit of Issue"; Code[10])
        {
            TableRelation = "Unit of Measure";
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(12; Quantity; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(13; "Estimated current value"; Decimal)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Description of Item"; Text[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Disposal Type"; Code[20])
        {
            TableRelation = "Disposal Types".Code where(Blocked = const(false));
            DataClassification = ToBeClassified;
        }
        field(16; "Disposal Methods"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Disposal Types".Description where(Code = field("Disposal Type")));
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Fixed Asset/Item No.")
        {
            Clustered = true;
        }
    }

    var
        DisposalHeader: Record "Disposal Header";
        FixedAsset: Record "Fixed Asset";
        DisposalPlan: Record "Disposal Plan Lines";

    trigger OnInsert()
    begin
        DisposalHeader.GET("Document No.");
        "Global Dimension 1 Code":=DisposalHeader."Global Dimension 1 Code";
        "Global Dimension 2 Code":=DisposalHeader."Global Dimension 2 Code";
        VALIDATE("Global Dimension 1 Code");
        VALIDATE("Global Dimension 2 Code");
        "Disposal Plan":=DisposalHeader."Disposal Plan";
    end;
}
