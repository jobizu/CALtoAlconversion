table 70105 "Solicitation Activity Schedule"
{
    Caption = 'Procurement Activity Schedule';

    fields
    {
        field(1; "Solicitation Type ID"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Activity Code"; Code[30])
        {
            TableRelation = "Procurement Activity Code"."Activity Code";
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Default Planned Duration"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Default Planned Duration (Days)';
        }
    }
    keys
    {
        key(Key1; "Solicitation Type ID", "Activity Code")
        {
            Clustered = true;
        }
    }
}
