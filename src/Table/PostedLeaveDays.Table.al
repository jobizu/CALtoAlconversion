table 69025 "Posted Leave Days"
{
    // BC29: Page 'Missing Page 69052' is missing
    // LookupPageId = "Missing Page 69052";
    // BC29: Page 'Missing Page 69052' is missing
    // DrillDownPageId = "Missing Page 69052";

    fields
    {
        field(1; "Employee No"; Code[10])
        {
            TableRelation = Employee;
        }
        field(2; Date; Date)
        {
        }
        field(3; "Adjustment Type"; Option)
        {
            FieldClass = Normal;
            OptionCaption = ' ,Positive,Negative';
            OptionMembers = " ",Positive,Negative;
        }
        field(4; "Leave Type"; Code[20])
        {
            TableRelation = "Leave Types";
        }
        field(5; "No. Of Days"; Decimal)
        {

            trigger OnValidate()
            begin
                  IF "Adjustment Type"="Adjustment Type"::Positive THEN BEGIN
                  IF "No. Of Days"<0 THEN
                  "No. Of Days":="No. Of Days"*-1;
                  END ELSE BEGIN
                  IF "No. Of Days">0 THEN
                  "No. Of Days":="No. Of Days"*-1;

                END;
            end;
        }
        field(6; Posted; Boolean)
        {
        }
    }
    keys
    {
        key(Key1; "Employee No", Date, "Adjustment Type")
        {
            SumIndexFields = "No. Of Days";
            Clustered = true;
        }
    }
}
