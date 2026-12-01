table 69666 "Job Application Requirements"
{

    fields
    {
        field(1; "Application No."; Code[30])
        {
            TableRelation = "Job Applications";
            DataClassification = ToBeClassified;
        }
        field(2; "Vacancy No."; Code[30])
        {
            TableRelation = "Recruitment Requisition Header";
            DataClassification = ToBeClassified;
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
        field(5; "Qualification Code"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(6; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(7; "Requirement Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Mandatory,Added Advantage';
            OptionMembers = Mandatory,"Added Advantage";
        }
        field(8; "Candidates Response"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Does Not Meet Criterion,Meets Criterion';
            OptionMembers = "Does Not Meet Criterion","Meets Criterion";
        }
        field(9; "No. of AutoMatched"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'No. of AutoMatched Qualification';
        }
        field(10; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Application No.", "Line No.")
        {
            Clustered = true;
        }
    }
}
