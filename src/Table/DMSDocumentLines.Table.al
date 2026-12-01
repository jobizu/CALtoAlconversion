table 50018 "DMS Document Lines"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Purchase Requisition,Imprest Memo,Imprest Surrender';
            OptionMembers = "Purchase Requisition","Imprest Memo","Imprest Surrender";
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Column Name"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Default Value"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(5; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Document No,Document Name,Vendor No,Customer No,Employee No';
            OptionMembers = " ","Document No","Document Name","Vendor No","Customer No","Employee No";
        }
        field(6; "Region Code"; Code[30])
        {
            TableRelation = County1.Code;
            DataClassification = ToBeClassified;
        }
        field(7; "Constituency Code"; Code[30])
        {
            TableRelation = Constituency.Code where("County Code" = field("Region Code"));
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
