table 65024 "Funding Decision Reasons"
{
    DataCaptionFields = Code, Description;
    Caption = 'Close Opportunity Code';
    LookupPageId = "Funding Decision Reasons List";
    DrillDownPageId = "Funding Decision Reasons List";

    fields
    {
        field(1; Code; Code[10])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "No. of Grant Applications"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("GFA Opportunity Entry" where("Close Opportunity Code" = field(Code)));
            Caption = 'No. of Grant Applications';
            Editable = false;
        }
        field(4; Type; Option)
        {
            Caption = 'Type';
            OptionCaption = 'Succesful,Non Successful';
            OptionMembers = Won,Lost;
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; Code, Description, Type)
        {
        }
    }
}
