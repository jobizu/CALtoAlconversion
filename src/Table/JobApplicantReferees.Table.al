table 56906 "Job Applicant Referees"
{

    fields
    {
        field(1; "Id Number"; Code[20])
        {
            TableRelation = "Hr Jobs Applicants"."ID Number";
        }
        field(2; Names; Text[200])
        {
        }
        field(3; Designation; Text[100])
        {
        }
        field(4; Institution; Text[100])
        {
        }
        field(5; Address; Text[200])
        {
        }
        field(6; "Telephone No"; Text[100])
        {
        }
        field(7; "E-Mail"; Text[100])
        {
        }
        field(8; "Employee No"; Code[30])
        {
        }
        field(9; Id; Integer)
        {
            AutoIncrement = true;
        }
    }
    keys
    {
        key(Key1; Id)
        {
            Clustered = true;
        }
    }
}
