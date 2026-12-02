table 69621 "Recruitment Req Requirement"
{
    // BC29: Page 'Missing Page 69604' is missing
    // LookupPageId = "Missing Page 69604";
    // BC29: Page 'Missing Page 69604' is missing
    // DrillDownPageId = "Missing Page 69604";

    fields
    {
        field(1; "Document No."; Code[30])
        {
            DataClassification = ToBeClassified;
            Description = 'Recruitment Header/Vacancy';
        }
        field(2; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Recruitment Requisition,Job Vacancy';
            OptionMembers = "Recruitment Requisition","Job Vacancy";
        }
        field(3; "Requirement ID"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Qualification Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ',Academic,Professional,Skills & Competencies,Experience,Ethics & Integrity,Physical Attributes';
            OptionMembers = " ",Academic,Professional,"Skills & Competencies",Experience,"Ethics & Integrity","Physical Attributes";
        }
        field(5; Description; Text[300])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Mandatory,Added Advantage,Affirmative Action';
            OptionMembers = Mandatory,"Added Advantage","Affirmative Action";
        }
        field(7; "Substitute Qualification Exist"; Boolean)
        {
        }
        field(8; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(9; "Qualification Code"; Code[30])
        {
            TableRelation = Qualification;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
