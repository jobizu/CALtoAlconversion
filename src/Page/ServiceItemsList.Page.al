page 50059 "Service Items List"
{
    Editable = false;
    Caption = 'Service Items List';
    SourceTable = "Service Items";
    PageType = List;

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
                field(Capex; Capex)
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
