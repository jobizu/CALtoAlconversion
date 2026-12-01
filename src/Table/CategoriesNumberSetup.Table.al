table 56052 "Categories Number Setup"
{

    fields
    {
        field(1; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(2; "copyright Category Code"; Code[20])
        {
            TableRelation = "Copyright Works Categories".Code;

            trigger OnValidate()
            begin
                Rec.RESET;
                Rec.SETRANGE(Rec."copyright Category Code", "copyright Category Code");
                IF Rec.FINDSET THEN BEGIN
                  ERROR('This category has already been assigned a number series');
                  END ELSE BEGIN
                copyrightWorks.RESET;
                IF copyrightWorks.GET("copyright Category Code") THEN
                  "Copyright Category Description":= copyrightWorks.Description;
                END;
            end;
        }
        field(3; "Copyright Category Description"; Text[200])
        {
        }
        field(4; "no series"; Code[50])
        {
            TableRelation = "No. Series".Code;
        }
    }
    keys
    {
        key(Key1; "Line No")
        {
            Clustered = true;
        }
    }

    var
        copyrightWorks: Record "Copyright Works Categories";
}
