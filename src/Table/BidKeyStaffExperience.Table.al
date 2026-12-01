table 70161 "Bid Key Staff Experience"
{
    Caption = 'Bid Key Staff Qualification';

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,,,,,,IEC Materials';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition"," ","  ","   ","    ","     ","IEC Materials";
        }
        field(2; "No."; Code[20])
        {
            TableRelation = "Purchase Header"."No.";
            DataClassification = ToBeClassified;
            Caption = 'Entry No.';
        }
        field(3; "Staff No."; Code[40])
        {
            DataClassification = ToBeClassified;
            Caption = 'Staff No.';
        }
        field(4; "Entry No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(5; "Vendor No."; Code[20])
        {
            TableRelation = Vendor;
            DataClassification = ToBeClassified;
        }
        field(6; "Proposed Project Role ID"; Code[50])
        {
            TableRelation = "Project Role Code"."Project Role Code";
            DataClassification = ToBeClassified;
            Description = 'This is the role of each staff on the Project. The system shall apply a filter on the IFS Key Staff Table, for the relevant IFS No, Staff Category, before the user can select the designation (Mapped to Project Role Field)';
        }
        field(7; "Experience Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,General Experience,Specialized Experience,Training Experience,No. of Handled Projects,Other Experience';
            OptionMembers = " ","General Experience","Specialized Experience","Training Experience","No. of Handled Projects","Other Experience";
        }
        field(8; "Years of Experience"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Experience Summary"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'Minimum Qualification Requirements';
        }
        field(10; "Sample Assignments/Projects"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Experience From Year"; Code[30])
        {
            TableRelation = "Calendar Year Code".Code;
            DataClassification = ToBeClassified;
        }
        field(12; "Experience To Year"; Code[30])
        {
            TableRelation = "Calendar Year Code".Code;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type", "No.", "Staff No.", "Entry No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
}
