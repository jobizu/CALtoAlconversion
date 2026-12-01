table 70100 "Procurement Plan Lines"
{

    fields
    {
        field(1; "Procurement Plan ID"; Code[20])
        {
            TableRelation = "Procurement Plan".Code;
            DataClassification = ToBeClassified;
        }
        field(2; "Planning Category"; Code[50])
        {
            TableRelation = "Procurement Category";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF ProcurementCategory.GET("Planning Category")THEN BEGIN
                  Description:=ProcurementCategory.Description;
                  END;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Procurement Type"; Code[30])
        {
            TableRelation = "Procurement Types".Code;
            DataClassification = ToBeClassified;
        }
        field(5; "Solicitation Type"; Code[30])
        {
            TableRelation = "Solicitation Type".Code;
            DataClassification = ToBeClassified;
        }
        field(6; "Procurement Method"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Open Tender,RFQ,RFP,Two-Stage Tender,Design Competition Tender,Restricted Tender,Direct Procurement,Low Value Procurement,Force Account,Framework Agreement,Reverse Auction';
            OptionMembers = " ","Open Tender",RFQ,RFP,"Two-Stage Tender","Design Competition Tender","Restricted Tender","Direct Procurement","Low Value Procurement","Force Account","Framework Agreement","Reverse Auction";
        }
        field(7; "Primary Source of Funds"; Code[50])
        {
            TableRelation = "Funding Source";
            DataClassification = ToBeClassified;
        }
        field(8; "Total Quantity"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry".Quantity where("Procurement Plan ID" = field("Procurement Plan ID"), "Planning Category" = field("Planning Category")));
        }
        field(9; "Total Budgeted Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Line Budget Cost" where("Procurement Plan ID" = field("Procurement Plan ID"), "Planning Category" = field("Planning Category")));
        }
        field(10; "Total Actual Cost"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Plan Entry"."Total Actual Costs" where("Procurement Plan ID" = field("Procurement Plan ID"), "Planning Category" = field("Planning Category")));
        }
        field(11; "PP Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Procurement Plan ID", "PP Line No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementCategory: Record "Procurement Category";
}
