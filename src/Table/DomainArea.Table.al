table 69618 "Domain Area"
{
    // BC29: Page 'Missing Page 69625' is missing
    // LookupPageId = "Missing Page 69625";
    // BC29: Page 'Missing Page 69625' is missing
    // DrillDownPageId = "Missing Page 69625";

    fields
    {
        field(1; Code; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Qualified Active Empl"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of Qualified Active Employees';
        }
        field(5; "Qualified Job Applicants"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }
}
