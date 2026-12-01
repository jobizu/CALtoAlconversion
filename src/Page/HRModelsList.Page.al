page 69201 "HR Models List"
{
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    SourceTable = "HR Models";
    PageType = List;
    CardPageId = "HR Models Card";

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
            part(Control1102755004; "HR Model Factbox")
            {
                SubPageLink = Type = field(Type);
            }
        }
    }
}
