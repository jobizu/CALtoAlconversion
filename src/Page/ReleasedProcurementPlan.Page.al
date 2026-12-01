page 75194 "Released Procurement Plan"
{
    SourceTable = "Procurement Plan";
    SourceTableView = where("Approval Status" = const(Released));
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
