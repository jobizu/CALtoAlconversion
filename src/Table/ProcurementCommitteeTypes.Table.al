table 70133 "Procurement Committee Types"
{
    LookupPageId = "Procurement Committee Types";
    DrillDownPageId = "Procurement Committee Types";

    fields
    {
        field(1; "Committee Type"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(2; "Title of Appointing Officer"; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Non-Staff Allowed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Min. No. of Members"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Procurement Comm Composition"."Minimum No. of Members" where("Committee Type" = field("Committee Type"), Role = filter(<> Secretary)));
            Description = 'Un-editable SUM calcfield field that links to the Procurement Comm Composition Table and sums the min. number of members required based on the composition';
            Editable = false;
        }
        field(5; Blocked; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Mandate Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Tender Opening,Tender Evaluation,Inspection & Acceptance,Asset Disposal,Tender Committee,Procurement Committee,Other';
            OptionMembers = "Tender Opening","Tender Evaluation","Inspection & Acceptance","Asset Disposal","Tender Committee","Procurement Committee",Other;
        }
        field(7; Description; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(8; "No. of Appointments Made"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Committee Type")
        {
            Clustered = true;
        }
    }
}
