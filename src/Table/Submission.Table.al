table 70023 Submission
{

    fields
    {
        field(1; SubidID; Integer)
        {
            AutoIncrement = true;
        }
        field(2; CompID; Code[60])
        {
        }
        field(3; username; Text[100])
        {
        }
        field(4; TenderID; Code[70])
        {
            TableRelation = "Procurement Request".No where(No = field(TenderID));
        }
        field(5; Submitted; Boolean)
        {
        }
        field(6; namecomp; Text[150])
        {
        }
        field(7; SubmissionDate; DateTime)
        {
        }
        field(8; Companyname; Text[150])
        {
        }
        field(9; validated; Text[30])
        {
        }
        field(10; named2; Text[100])
        {
        }
        field(11; ENDDATE; Date)
        {
        }
        field(12; Downloaddate; DateTime)
        {
        }
        field(13; verifydate; DateTime)
        {
        }
    }
    keys
    {
        key(Key1; SubidID)
        {
            Clustered = true;
        }
    }
}
