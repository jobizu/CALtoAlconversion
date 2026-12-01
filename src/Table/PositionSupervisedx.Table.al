table 69107 "Position Supervisedx"
{

    fields
    {
        field(1; "Job ID"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;
        }
        field(2; "Position Supervised"; Code[20])
        {
            TableRelation = "Company Jobs"."Job ID";
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Jobs.GET("Position Supervised") THEN
                Description:=Jobs."Job Description";
            end;
        }
        field(3; Description; Text[250])
        {
        }
        field(4; Remarks; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; "Job ID", "Position Supervised")
        {
            Clustered = true;
        }
    }

    var
        Jobs: Record "Company Jobs";
}
