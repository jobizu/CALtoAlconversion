table 70149 "IFS Purchase Activity Schedule"
{

    fields
    {
        field(1; "Procurement Plan ID"; Code[30])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "PP Entry"; Integer)
        {
            TableRelation = "PP Purchase Activity Schedule"."PP Entry";
            DataClassification = ToBeClassified;
        }
        field(3; "Planning Category"; Code[50])
        {
            TableRelation = "Procurement Category".Code;
            DataClassification = ToBeClassified;
        }
        field(4; "Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction";
        }
        field(5; "Activity Code"; Code[30])
        {
            TableRelation = "Procurement Activity Code"."Activity Code";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Activity.RESET;
                Activity.SETRANGE("Activity Code","Activity Code");
                IF Activity.FINDSET THEN
                  "Activity Description":=Activity.Description
            end;
        }
        field(6; "Default Planned Duration(Days)"; Decimal)
        {
            DataClassification = ToBeClassified;
            Description = 'Default Planned Duration (Days)';
        }
        field(7; "Actual Duration (Days)"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(8; "Planned Dates"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Actual Dates"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Line no"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(11; "Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(12; "Activity Description"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Document No"; Code[30])
        {
            TableRelation = "Standard Purchase Code";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No", "Procurement Plan ID", "PP Entry", "Planning Category", "Line no")
        {
            Clustered = true;
        }
    }

    var
        Activity: Record "Procurement Activity Code";
}
