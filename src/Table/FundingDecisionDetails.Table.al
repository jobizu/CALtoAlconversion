table 65044 "Funding Decision Details"
{
    DataCaptionFields = Code, Description;
    Caption = 'Close Opportunity Code';
    LookupPageId = "Funding Decision Reasons List";
    DrillDownPageId = "Funding Decision Reasons List";

    fields
    {
        field(1; Code; Code[10])
        {
            TableRelation = "Funding Decision Reasons";
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; "Decision Code"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
        }
    }
    keys
    {
        key(Key1; Code, "Decision Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, "Decision Code", Field4)
        {
        }
    }
}
