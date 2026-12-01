table 69014 "Salary Pointers"
{
    LookupPageId = "Salary pointers";
    DrillDownPageId = "Salary pointers";

    fields
    {
        field(1; "Salary Pointer"; Code[10])
        {
            NotBlank = true;
        }
        field(2; "Basic Pay int"; Integer)
        {
        }
        field(3; "Basic Pay"; Decimal)
        {
        }
        field(4; "Salary Scale"; Code[10])
        {
            TableRelation = "Salary Scales";
        }
        field(5; "Pointer Int"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Min Salary"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Max Salary"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Salary Scale", "Salary Pointer", "Basic Pay int")
        {
            Clustered = true;
        }
        key(Key2; "Basic Pay int")
        {
        }
    }
}
