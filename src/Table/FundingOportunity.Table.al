table 59050 "Funding Oportunity"
{

    fields
    {
        field(1; No; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; Name; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Donor Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Internal,External';
            OptionMembers = "Internal",External;
        }
        field(4; "Donor No"; Code[50])
        {
            TableRelation = Customer;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF Cust.GET("Donor No") THEN
                  "Donor Name":=Cust.Name;
            end;
        }
        field(5; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Date Awarded"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Total Amount Applied"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Internal Grants Application"."Amount Applied" where("Fund Opportunity" = field(No)));
        }
        field(8; Closed; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(9; Open; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending,Approved,Cancelled,Rejected';
            OptionMembers = Open,Pending,Approved,Cancelled,Rejected;
        }
        field(11; "Donor Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Eligibility Criteria"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        Cust: Record Customer;
}
