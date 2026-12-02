table 69241 "HR Employee Attachments"
{
    // BC29: Page 'Missing Page 51516218' is missing
    // LookupPageId = "Missing Page 51516218";

    fields
    {
        field(1; "Employee No"; Code[50])
        {
            TableRelation = Employee."No.";
            NotBlank = true;
        }
        field(2; "Document Description"; Text[200])
        {
            NotBlank = true;
        }
        field(3; "Document Link"; Text[200])
        {
        }
        field(6; "Attachment No."; Integer)
        {
            AutoIncrement = true;
            Editable = false;
        }
        field(7; "Language Code (Default)"; Code[10])
        {
            TableRelation = Language;
        }
        field(8; Attachment; Option)
        {
            OptionMembers = No,Yes;
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Employee No", "Document Description")
        {
            Clustered = true;
        }
    }

    var
        DocLink: Record "HR Employee Attachments";

    procedure PlaceFilter(prompt: Boolean; EmployeeNo: Code[10]): Boolean
    begin
        IF prompt THEN BEGIN
        SETFILTER("Employee No",EmployeeNo);
        END;
    end;
}
