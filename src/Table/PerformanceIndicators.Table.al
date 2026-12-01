table 56214 "Performance Indicators"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Year; Code[30])
        {
            TableRelation = "Appraisal  Period";
        }
        field(3; "Global Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            CaptionClass = '1,1,1';
        }
        field(4; Description; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Line No", Description)
        {
            Clustered = true;
        }
    }

    var
        description: Record "Performance Indicators";
}
