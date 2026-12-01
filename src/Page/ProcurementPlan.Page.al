page 75009 "Procurement Plan"
{
    Editable = false;
    SourceTable = "Procurement Plan";
    SourceTableView = where("Plan Type" = const(Consolidated));
    PageType = List;
    CardPageId = "Procurement Plan Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Corporate Strategic Plan ID"; "Corporate Strategic Plan ID")
                {
                }
                field("Financial Budget ID"; "Financial Budget ID")
                {
                }
                field("Financial Year Code"; "Financial Year Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control28; Outlook)
            {
            }
            systempart(Control29; Notes)
            {
            }
            systempart(Control30; MyNotes)
            {
            }
            systempart(Control31; Links)
            {
            }
        }
    }
}
