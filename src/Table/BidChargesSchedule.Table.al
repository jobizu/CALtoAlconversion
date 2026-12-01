table 70066 "Bid Charges Schedule"
{
    LookupPageId = "Bid Charges Schedule";
    DrillDownPageId = "Bid Charges Schedule";

    fields
    {
        field(1; Code; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
        field(4; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Effective Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'IFP,IFS';
            OptionMembers = IFP,IFS;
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
