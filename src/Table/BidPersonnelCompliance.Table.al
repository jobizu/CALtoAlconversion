table 70211 "Bid Personnel Compliance"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "Document No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'Document No.';
        }
        field(3; "Staff Role Code"; Code[20])
        {
            TableRelation = "IFS Key Staff"."Staff Role Code";
            DataClassification = ToBeClassified;
            Caption = 'Staff Role Code';

            trigger OnValidate()
            begin
                IfsKeyStaff.RESET;
                IfsKeyStaff.SETRANGE("Staff Role Code","Staff Role Code");
                IF IfsKeyStaff.FINDSET THEN BEGIN
                  CALCFIELDS("Actual No. of Proposed Staff");
                  Description:=IfsKeyStaff."Title/Designation Description";
                  "Staff Category":=IfsKeyStaff."Staff Category";
                  "Minimum No. of Required Staff":=IfsKeyStaff."Min No. of Recomm Staff";
                  IF "Minimum No. of Required Staff"<= "Actual No. of Proposed Staff" THEN
                    "Compliance Check":='COMPLIANT'
                  ELSE
                    "Compliance Check":='NON-COMPLIANT';
                  END;
            end;
        }
        field(4; Description; Text[70])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Staff Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Management/Executive Staff,Technical Staff,Consultant,Project Mgt Staff,Site/Delivery Staff,Support Staff,Other';
            OptionMembers = " ","Management/Executive Staff","Technical Staff",Consultant,"Project Mgt Staff","Site/Delivery Staff","Support Staff",Other;
            Editable = false;
        }
        field(6; "Minimum No. of Required Staff"; Integer)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Mandatory,Optional';
            OptionMembers = Mandatory,Optional;
            Editable = true;
        }
        field(8; "Actual No. of Proposed Staff"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Key Staff" where("Proposed Project Role ID" = field("Staff Role Code")));
            Editable = false;
        }
        field(9; "Compliance Check"; Text[60])
        {
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No.", "Staff Role Code")
        {
            Clustered = true;
        }
    }

    var
        IfsKeyStaff: Record "IFS Key Staff";
}
