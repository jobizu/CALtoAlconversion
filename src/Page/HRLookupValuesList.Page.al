page 69242 "HR Lookup Values List"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "HR Lookup Values";
    PageType = List;
    CardPageId = "HR Lookup Values Card";

    layout
    {
        area(Content)
        {
            repeater(Control1102755000)
            {
                Editable = true;
                field(Type; Type)
                {
                    Enabled = false;
                }
                field(Code; Code)
                {
                    Enabled = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1102755004; "HR Lookup Values Factbox")
            {
                SubPageLink = Type = field(Type);
            }
        }
    }
}
