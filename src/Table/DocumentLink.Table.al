table 69121 "Document Link"
{

    fields
    {
        field(1; "Employee No"; Code[20])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; "Document Description"; Text[100])
        {
            NotBlank = true;
        }
        field(3; "Document Link"; Text[200])
        {
        }
        field(5; ggg; Text[30])
        {
        }
        field(6; "Attachment No."; Integer)
        {
        }
        field(7; "Language Code (Default)"; Code[10])
        {
            TableRelation = Language;
        }
        field(8; Attachement; Option)
        {
            OptionMembers = No,Yes;
        }
    }
    keys
    {
        key(Key1; "Employee No", "Document Description")
        {
            Clustered = true;
        }
    }
}
