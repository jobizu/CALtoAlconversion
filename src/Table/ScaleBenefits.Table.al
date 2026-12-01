table 69019 "Scale Benefits"
{

    fields
    {
        field(1; "Salary Scale"; Code[10])
        {
            TableRelation = "Salary Scales";
        }
        field(2; "Salary Pointer"; Code[10])
        {
            TableRelation = "Salary Pointers"."Salary Pointer";
        }
        field(3; "ED Code"; Code[10])
        {
            TableRelation = EarningsX;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF EarningRec.GET("ED Code") THEN
                BEGIN
                 "ED Description":=EarningRec.Description;
                END;
            end;
        }
        field(4; Amount; Decimal)
        {
        }
        field(5; "ED Description"; Text[30])
        {
        }
        field(6; "G/L Account"; Code[20])
        {
        }
        field(7; "Basic Salary"; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Salary Scale", "Salary Pointer", "ED Code")
        {
            Clustered = true;
        }
    }

    var
        EarningRec: Record EarningsX;
}
