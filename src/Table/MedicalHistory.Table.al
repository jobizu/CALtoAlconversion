table 69116 "Medical History"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            NotBlank = true;
        }
        field(2; Description; Text[150])
        {
            TableRelation = "Medical Information".Description;
            NotBlank = true;
        }
        field(3; Results; Text[200])
        {
        }
        field(4; Date; Date)
        {
        }
        field(5; Remarks; Text[200])
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", Description)
        {
            Clustered = true;
        }
    }
}
