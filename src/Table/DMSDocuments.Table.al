table 50007 "DMS Documents"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Purchase Requisition,Imprest Memo,Imprest Surrender,Store Requisition,Sales Invoices,Purchase Invoices,Standing Imprest,Petty Cash,Payment Voucher,Staff Claim,Case Management';
            OptionMembers = "Purchase Requisition","Imprest Memo","Imprest Surrender","Store Requisition","Sales Invoices","Purchase Invoices","Standing Imprest","Petty Cash","Payment Voucher","Staff Claim","Case Management";
        }
        field(2; Name; Text[200])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Sharepoint URL"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Document Path"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Library Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Folder Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document Type")
        {
            Clustered = true;
        }
    }
}
