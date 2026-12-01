table 80030 "Risk Likelihood Level"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Likelihood Level"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[255])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Min Occurrence Prob(%)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Max Occurrence Prob(%)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; Code, "Likelihood Level")
        {
            Clustered = true;
        }
    }
}
