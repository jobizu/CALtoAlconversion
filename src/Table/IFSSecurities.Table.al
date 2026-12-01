table 70144 "IFS Securities"
{
    LookupPageId = "IFS Securities";
    DrillDownPageId = "IFS Securities";

    fields
    {
        field(1; "IFS Code"; Code[50])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Form of Security"; Code[50])
        {
            TableRelation = "Tender Security Types".Code;
            DataClassification = ToBeClassified;
        }
        field(3; "Security Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Bid/Tender Security,Performance/Contract Security,Advance Payment Security';
            OptionMembers = "Bid/Tender Security","Performance/Contract Security","Advance Payment Security";
        }
        field(4; "Required at Bid Submission"; Boolean)
        {
            DataClassification = ToBeClassified;
            Description = 'Used to mark all Securities that the Vendor has to provide at the bid submission stage';
        }
        field(5; Description; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Security Amount (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Bid Security Validity Expiry"; Date)
        {
            DataClassification = ToBeClassified;
            Caption = 'Bid Security Validity Expiry Date';
            Description = 'Bid Security Validity Expiry Date';
        }
        field(8; "Nature of Security"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Monetary,Non-Monetary';
            OptionMembers = Monetary,"Non-Monetary";
        }
    }
    keys
    {
        key(Key1; "IFS Code", "Form of Security")
        {
            Clustered = true;
        }
    }
}
