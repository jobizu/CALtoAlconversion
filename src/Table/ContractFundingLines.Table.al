table 65031 "Contract Funding Lines"
{

    fields
    {
        field(1; "Project Contract No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(3; "Year Code"; Code[50])
        {
            TableRelation = "Funding Year Codes";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                IF FundingYear.GET("Year Code") THEN BEGIN
                  Description:=FundingYear.Description;
                  END;
            end;
        }
        field(4; Description; Code[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Budget Start Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Budget End Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Funding Customer"; Code[50])
        {
            TableRelation = Customer where("Funding Class" = const(Grant));
            DataClassification = ToBeClassified;
        }
        field(8; "Grant ID"; Code[50])
        {
            TableRelation = "Grant Funding Application" where("Application Status" = const(Won));
            DataClassification = ToBeClassified;
        }
        field(9; "Funding Currency"; Code[50])
        {
            TableRelation = Currency;
            DataClassification = ToBeClassified;
        }
        field(10; "Approved Funding Limit"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Job No"; Code[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job."No." where("Project Funding Contract No" = field("Project Contract No."), "Country Entry Code" = field("Year Code")));
        }
        field(12; "Job Status"; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Job.Status where("Project Funding Contract No" = field("Project Contract No."), "Country Entry Code" = field("Year Code")));
            OptionCaption = 'Planning,Quote,Open,Completed';
            OptionMembers = Planning,Quote,Open,Completed;
        }
    }
    keys
    {
        key(Key1; "Project Contract No.", "Line No", "Year Code", "Funding Customer", "Grant ID", "Funding Currency")
        {
            Clustered = true;
        }
    }

    var
        FundingYear: Record "Funding Year Codes";
}
