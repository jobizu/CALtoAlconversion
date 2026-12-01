table 70135 "Procurement Committee Function"
{

    fields
    {
        field(1; "Committee Type"; Code[20])
        {
            TableRelation = "Procurement Committee Types"."Committee Type";
            DataClassification = ToBeClassified;
        }
        field(2; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Act Reference"; Text[200])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Committee Type", "Entry No.")
        {
            Clustered = true;
        }
    }
}
