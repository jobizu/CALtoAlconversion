table 69653 "Applicant_Employee Hobby"
{

    fields
    {
        field(1; "Document Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Employee,Job Applicant';
            OptionMembers = Employee,"Job Applicant";
        }
        field(2; "No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "Hobby Type"; Code[30])
        {
            // BC29: Table 'Missing Table 69651' is missing
            // TableRelation = "Missing Table 69651" where(Field2 = field("Hobby Category"));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                // BC29: Table 69651 (Hobby Type) is missing
                // IF HobbyType.GET("Hobby Type") THEN BEGIN
                  // "Hobby Category":=HobbyType."Hobby Categgory";
                   // Description:=HobbyType.Description;
                   // END
            end;
        }
        field(4; "Hobby Category"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Travel/Sports/Adventure,Games,Arts & Creatives,Food & Cooking,Collecting,Others';
            OptionMembers = "Travel/Sports/Adventure",Games,"Arts & Creatives","Food & Cooking",Collecting,Others;
        }
        field(5; Description; Text[150])
        {
            DataClassification = ToBeClassified;
        }
        field(6; "Line No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.", "Line No.")
        {
            Clustered = true;
        }
    }

    var
        // BC29: Table 'Missing Table 69651' is missing
        // HobbyType: Record "Missing Table 69651";
}
