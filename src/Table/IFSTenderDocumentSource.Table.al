table 70143 "IFS Tender Document Source"
{

    fields
    {
        field(1; "Document No."; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
        field(2; "Tender Source ID"; Code[50])
        {
            TableRelation = "Tender Document Source".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Tender Document Source table';
        }
        field(3; Description; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Url Link"; Text[60])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Date Published"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Bid Charge Code"; Code[30])
        {
            TableRelation = "Bid Charges Schedule".Code;
            DataClassification = ToBeClassified;
            Description = 'Linked to Bid Charge Schedule to determine default charges for accessing/obtaining tender documents';

            trigger OnValidate()
            begin
                BidCharge.RESET;
                BidCharge.SETRANGE(Code,"Bid Charge Code");
                IF BidCharge.FINDSET THEN
                  "IFS Application Fees (LCY)":=BidCharge.Amount
            end;
        }
        field(7; "IFS Application Fees (LCY)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Tender Source ID")
        {
            Clustered = true;
        }
    }

    var
        BidCharge: Record "Bid Charges Schedule";
}
