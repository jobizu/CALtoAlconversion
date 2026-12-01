page 75003 "Procurement Types"
{
    SourceTable = "Procurement Types";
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
                field(Description; Description)
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action11)
            {
                Caption = '&Salesperson';
                Image = SalesPerson;
                action(RFIs)
                {
                    RunObject = page "Request For Information";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = Info;
                    PromotedCategory = Category4;
                }
                action("Invitation For Supply")
                {
                    RunObject = page "Draft Invitation For Supply";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = InwardEntry;
                    PromotedCategory = Category4;
                }
                action(Bids)
                {
                    RunObject = page Bidders;
                    Promoted = true;
                    Image = BinLedger;
                    PromotedCategory = Category4;
                }
                action("Prequalification Categories")
                {
                    RunObject = page "Procurement Categories";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = CoupledOpportunity;
                    PromotedCategory = Category4;
                }
                action("Procurement Plan Entries")
                {
                    RunObject = page "Procurement Plan Lines";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = OutboundEntry;
                    PromotedCategory = Category4;
                }
                action("Solicitation Types")
                {
                    RunObject = page "Solicitation Procurement Types";
                    RunPageLink = "Procument Type" = field(Code);
                    Promoted = true;
                    Image = BlanketOrder;
                    PromotedCategory = Category4;
                }
                action("Assigned Quotes")
                {
                    RunObject = page "Purchase Quotes";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = Quote;
                    PromotedCategory = Category4;
                }
                action("Assigned Purchase Orders")
                {
                    RunObject = page "Purchase Order List";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = Order;
                    PromotedCategory = Category4;
                }
                action("Assigned Purchase Agreements")
                {
                    RunObject = page "Blanket Purchase Orders";
                    RunPageLink = "Procurement Type" = field(Code);
                    Promoted = true;
                    Image = BlanketOrder;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}
