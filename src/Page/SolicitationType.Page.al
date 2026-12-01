page 75004 "Solicitation Type"
{
    SourceTable = "Solicitation Type";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field("Default Procurement Method"; "Default Procurement Method")
                {
                }
                field(Description; Description)
                {
                }
                field("Supplier Set"; "Supplier Set")
                {
                }
                field("Preliminary RFI"; "Preliminary RFI")
                {
                }
                field("Default Bid Selection Method"; "Default Bid Selection Method")
                {
                }
                field("Bid Evaluation Template"; "Bid Evaluation Template")
                {
                }
                field("No. of Invitations"; "No. of Invitations")
                {
                }
                field("No. of Responses"; "No. of Responses")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control12; Outlook)
            {
            }
            systempart(Control13; Notes)
            {
            }
            systempart(Control14; MyNotes)
            {
            }
            systempart(Control15; Links)
            {
            }
            // TODO: chart part not supported in AL: Q5402-01
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action28)
            {
                Image = SalesPerson;
                action("Solicitation Schedule")
                {
                    RunObject = page "Solicitation Activity Schedule";
                    RunPageLink = "Solicitation Type ID" = field(Code);
                    Promoted = true;
                    Image = Planning;
                    PromotedCategory = Process;
                }
                action(RFIs)
                {
                    RunObject = page "Request For Information";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = Info;
                    PromotedCategory = Category4;
                }
                action("Invitation For Supply")
                {
                    RunObject = page "Draft Invitation For Supply";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = InwardEntry;
                    PromotedCategory = Category4;
                }
                action(Quotes)
                {
                    RunObject = page "Purchase Quotes";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category4;
                }
                action("Purchase Orders")
                {
                    RunObject = page "Purchase Order List";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = Order;
                    PromotedCategory = Category4;
                }
                action("Purchase Agreements")
                {
                    RunObject = page "Blanket Purchase Orders";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = BlanketOrder;
                    PromotedCategory = Category4;
                }
                action("Procurement Types")
                {
                    RunObject = page "Solicitation Procurement Types";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = Allocate;
                    PromotedCategory = Category4;
                }
                action("Procurement Activities")
                {
                    RunObject = page "Solicitation Activity Schedule";
                    RunPageLink = "Solicitation Type ID" = field(Code);
                    Promoted = true;
                    Image = CapacityLedger;
                    PromotedCategory = Category4;
                }
                action("Procurement plan entries")
                {
                    RunObject = page "Procurement Plan Entry";
                    RunPageLink = "Solicitation Type" = field(Code);
                    Promoted = true;
                    Image = EntriesList;
                    PromotedCategory = Category4;
                }
                action("Submitted Bids")
                {
                    RunObject = page Bidders;
                    Promoted = true;
                    PromotedIsBig = true;
                    Image = Bin;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
