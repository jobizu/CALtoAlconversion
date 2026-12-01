table 70115 "Debarment Reason Code"
{
    LookupPageId = "Debarment Reason Code";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Reason Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Debarment,Reinstatement';
            OptionMembers = Debarment,Reinstatement;
        }
        field(3; Description; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "No. of Vendors"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Sum calcfield mapped to the Vendor Debarment Entry Table';
        }
        field(5; Blocked; Boolean)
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
}
