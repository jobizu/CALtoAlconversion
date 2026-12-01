table 69222 "Training Cost"
{

    fields
    {
        field(1; "Training ID"; Code[50])
        {
            Editable = false;
        }
        field(2; "Cost Item"; Code[30])
        {
            TableRelation = "HR Models".Code where(Type = filter("Training Item Cost"));
        }
        field(3; Cost; Decimal)
        {
        }
        field(4; "Cost Item Description"; Text[100])
        {
        }
    }
    keys
    {
        key(Key1; "Training ID", "Cost Item")
        {
            Clustered = true;
        }
    }
}
