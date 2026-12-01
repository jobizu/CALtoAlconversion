table 59051 "Internal Grants Application"
{

    fields
    {
        field(1; No; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Fund Opportunity"; Code[50])
        {
            TableRelation = "Funding Oportunity";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF FundOp.GET("Fund Opportunity") THEN
                  "Fund Name":=FundOp.Name;
            end;
        }
        field(3; "Fund Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "PI No"; Code[30])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF emp.GET("PI No") THEN
                  "PI Name":=emp."First Name"+' '+emp."Middle Name"+' '+emp."Last Name";
            end;
        }
        field(5; "PI Name"; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Amount Applied"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Application Send"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; Status; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending,Approved,Cancelled,Rejected';
            OptionMembers = Open,Pending,Approved,Cancelled,Rejected;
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
        emp: Record Employee;
        FundOp: Record "Funding Oportunity";
}
