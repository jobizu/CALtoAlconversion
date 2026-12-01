table 70086 "RFI Restricted Vendor Category"
{
    LookupPageId = "Supplier Category";
    DrillDownPageId = "Supplier Category";

    fields
    {
        field(1; "Document No"; Code[30])
        {
            NotBlank = true;
            Description = 'Linked to RFI Table (Invitation For Prequalification)';
        }
        field(2; "Prequalification Category ID"; Code[30])
        {
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Prequalification Category Table';
        }
        field(3; "Restricted Vendor Category ID"; Code[30])
        {
            TableRelation = "Special Vendor Category".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Vendor Category Table';
        }
        field(4; Description; Text[250])
        {
        }
        field(5; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Invitation For Prequalification,EOI Invitation';
            OptionMembers = " ","Invitation For Prequalification","EOI Invitation";
        }
    }
    keys
    {
        key(Key1; "Document Type", "Document No", "Prequalification Category ID", "Restricted Vendor Category ID")
        {
            Clustered = true;
        }
    }
}
