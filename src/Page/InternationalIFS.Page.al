page 75212 "International IFS"
{
    Caption = 'International Invitation for Supply';
    SourceTable = "Standard Purchase Code";
    SourceTableView = where("Target Bidder Group" = const("International Bidders"));
    PageType = List;
    CardPageId = "Request For Quotation (RFQ)";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Procurement Method"; "Procurement Method")
                {
                }
                field("Solicitation Type"; "Solicitation Type")
                {
                }
                field("External Document No"; "External Document No")
                {
                }
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Procurement Category ID"; "Procurement Category ID")
                {
                }
                field("Project ID"; "Project ID")
                {
                }
                field("Assigned Procurement Officer"; "Assigned Procurement Officer")
                {
                }
                field("Road Code"; "Road Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control7; Outlook)
            {
            }
            systempart(Control8; Notes)
            {
            }
            systempart(Control9; MyNotes)
            {
            }
            systempart(Control10; Links)
            {
            }
        }
    }
}
