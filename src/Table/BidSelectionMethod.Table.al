table 70070 "Bid Selection Method"
{
    LookupPageId = "Bid Selection Method";
    DrillDownPageId = "Bid Selection Method";

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Overview; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Applies To Goods"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Applies To Works"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Applies To Services"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "No. of Invitations For Supply"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; Blocked; Boolean)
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
