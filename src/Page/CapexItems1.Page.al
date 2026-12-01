page 69065 "Capex Items1"
{
    Editable = false;
    SourceTable = "Document Approval Delegation";
    SourceTableView = where(Field108 = const(Yes));
    PageType = List;
    CardPageId = "Capex Items";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Service Code"; "Service Code")
                {
                }
                field("Service Name"; "Service Name")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("G/L Account Name"; "G/L Account Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000007; Notes)
            {
            }
            systempart(Control1000000008; MyNotes)
            {
            }
            systempart(Control1000000009; Links)
            {
            }
        }
    }
}
