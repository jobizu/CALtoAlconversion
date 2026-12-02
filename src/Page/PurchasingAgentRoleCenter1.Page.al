page 70119 "Purchasing Agent Role Center1"
{
    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(RoleCenter)
        {
            group(Control1900724808)
            {
                part(Control1907662708; "Purchase Agent Activities")
                {
                }
            }
            group(Control1900724708)
            {
                systempart(Control43; MyNotes)
                {
                }
                part(Control25; "Purchase Performance")
                {
                }
                part(Control37; "Purchase Performance")
                {
                    Visible = false;
                }
                part(Control21; "Inventory Performance")
                {
                }
                part(Control44; "Inventory Performance")
                {
                    Visible = false;
                }
                part(Control35; "My Job Queue")
                {
                    Visible = false;
                }
                part(Control1902476008; "My Vendors")
                {
                }
                part(Control1905989608; "My Items")
                {
                }
            }
        }
    }

    actions
    {
        area(Reporting)
        {
            action(Action5)
            {
                RunObject = report "Vendor - Top 10 List";
                Caption = 'Vendor - T&op 10 List';
                Image = Report;
            }
            action(Action6)
            {
                RunObject = report "Vendor/Item Purchases";
                Caption = 'Vendor/&Item Purchases';
                Image = Report;
            }
            separator(Action28)
            {
            }
            action(Action8)
            {
                RunObject = report "Inventory - Availability Plan";
                Caption = 'Inventory - &Availability Plan';
                Image = ItemAvailability;
            }
            // BC29: Report 'Missing Report 51511169' is missing
            // action("Purchase Order Report")
            // {
                // RunObject = report "Missing Report 51511169";
            // }
            action(Action9)
            {
                RunObject = report "Inventory Purchase Orders";
                Caption = 'Inventory &Purchase Orders';
                Image = Report;
            }
            action(Action13)
            {
                RunObject = report "Inventory - Vendor Purchases";
                Caption = 'Inventory - &Vendor Purchases';
                Image = Report;
            }
            action(Action14)
            {
                RunObject = report "Inventory Cost and Price List";
                Caption = 'Inventory &Cost and Price List';
                Image = Report;
            }
            separator(Action53)
            {
            }
            // BC29: Report 'Missing Report 51511437' is missing
            // action(Action54)
            // {
                // RunObject = report "Missing Report 51511437";
                // Caption = 'Requisition by Item';
                // Image = Aging;
            // }
            // BC29: Report 'Missing Report 51511441' is missing
            // action(Action55)
            // {
                // RunObject = report "Missing Report 51511441";
                // Caption = 'Requisition by Date';
                // Image = Alerts;
            // }
            // BC29: Report 'Missing Report 51511473' is missing
            // action(Action99)
            // {
                // RunObject = report "Missing Report 51511473";
                // Caption = 'Purchase Order Analysis ';
            // }
        }
        area(Embedding)
        {
            action(Action7)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Purchase Orders';
            }
            action("Procurement Plan")
            {
                RunObject = page "Procurement Plans List";
            }
            action(Action3)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Open Orders ';
                RunPageView = where(Status = filter(Open));
            }
            action(Action100)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Pending Approval ';
                RunPageView = where(Status = filter("Pending Approval"));
            }
            action(Action101)
            {
                RunObject = page "Purchase Order List";
                Caption = 'Approved Purchase Orders ';
                RunPageView = where(Status = filter(Released));
            }
            action(Action76)
            {
                RunObject = page "Purchase Quotes";
                Caption = 'Purchase Quotes';
            }
            action(Action78)
            {
                RunObject = page "Blanket Purchase Orders";
                Caption = 'Blanket Purchase Orders';
            }
            action(Action82)
            {
                RunObject = page "Purchase Invoices";
                Caption = 'Purchase Invoices';
            }
            action(Action83)
            {
                RunObject = page "Purchase Return Order List";
                Caption = 'Purchase Return Orders';
            }
            action(Action31)
            {
                RunObject = page "Purchase Credit Memos";
                Caption = 'Purchase Credit Memos';
            }
            action(Action26)
            {
                RunObject = page "Assembly Orders";
                Caption = 'Assembly Orders';
            }
            action(Action32)
            {
                RunObject = page "Sales Order List";
                Caption = 'Sales Orders';
                Image = Order;
            }
            action(Action85)
            {
                RunObject = page "Vendor List";
                Caption = 'Vendors';
                RunPageView = where("Vendor Type" = const(Trade));
                Image = Vendor;
                RunPageMode = View;
            }
            action(Action88)
            {
                RunObject = page "Item List";
                Caption = 'Items';
                Image = Item;
            }
            action(Action91)
            {
                RunObject = page "Catalog Item List";
                Caption = 'Nonstock Items';
                Image = NonStockItem;
            }
            action(Action94)
            {
                RunObject = page "Stockkeeping Unit List";
                Caption = 'Stockkeeping Units';
                Image = SKU;
            }
            action(Action95)
            {
                RunObject = page "Analysis Report Purchase";
                Caption = 'Purchase Analysis Reports';
                RunPageView = where("Analysis Area" = filter(Purchase));
            }
            action(Action96)
            {
                RunObject = page "Analysis Report Inventory";
                Caption = 'Inventory Analysis Reports';
                RunPageView = where("Analysis Area" = filter(Inventory));
            }
            action(Action10)
            {
                RunObject = page "Item Journal Batches";
                Caption = 'Item Journals';
                RunPageView = where("Template Type" = const(Item), Recurring = const(false));
            }
            action(Action17)
            {
                RunObject = page "General Journal Batches";
                Caption = 'Purchase Journals';
                RunPageView = where("Template Type" = const(Purchases), Recurring = const(false));
            }
            action(Action19)
            {
                RunObject = page "Req. Wksh. Names";
                Caption = 'Requisition Worksheets';
                RunPageView = where("Template Type" = const("Req."), Recurring = const(false));
            }
            action(Action20)
            {
                RunObject = page "Req. Wksh. Names";
                Caption = 'Subcontracting Worksheets';
                RunPageView = where("Template Type" = const("For. Labor"), Recurring = const(false));
            }
            action(Action22)
            {
                RunObject = page "Standard Cost Worksheet Names";
                Caption = 'Standard Cost Worksheets';
            }
            action(Action86)
            {
                RunObject = page "Config. Packages";
                Caption = 'Config. Packages';
            }
        }
        area(Sections)
        {
            group(Action45)
            {
                Caption = 'Store Requisitions';
                Image = LotInfo;
                action(Action50)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'Store Requisitions List';
                }
                action(Action49)
                {
                    RunObject = page "Approved Store Requisitions";
                    Caption = 'Released Store Requisitions';
                }
                action(Action51)
                {
                    RunObject = page "Posted Store Requisitions";
                    Caption = 'Store Requisitions Posted';
                }
                action(Action48)
                {
                    RunObject = page "Approved Stock Returns";
                    Caption = 'Stock Return';
                }
            }
            group(Action93)
            {
                Caption = 'Purchase Requisitions ';
                Image = LotInfo;
                action(Action92)
                {
                    RunObject = page "Purchase Requisitions List";
                    Caption = 'Purchase Requisitions List';
                }
                action(Action90)
                {
                    RunObject = page "Approved Purchase Requisition";
                    Caption = 'Released Purchase Requsitions ';
                }
            }
            group(Action57)
            {
                Caption = 'Self Service';
                Image = Travel;
                action(Action52)
                {
                    RunObject = page "Imprest Memos";
                    Caption = 'Imprest Request';
                }
                action(Action105)
                {
                    RunObject = page "Imprest Requisitions";
                    Caption = 'Imprest Request';
                }
                action(Action104)
                {
                    RunObject = page "Imprest Surrenders";
                    Caption = 'Imprest Surrender';
                }
                action(Action75)
                {
                    RunObject = page "Staff Claims";
                    Caption = 'Claims Refund';
                }
                action(Action74)
                {
                    RunObject = page "Purchase Requisitions List";
                    Caption = 'Purchase Requisition ';
                }
                action(Action73)
                {
                    RunObject = page "Store Requisitions";
                    Caption = 'Store Requisition ';
                    Image = Vendor;
                }
                action(Action72)
                {
                    RunObject = page "Leave Applications List";
                    Caption = 'Leave Application ';
                    Image = Balance;
                }
                action(Action60)
                {
                    RunObject = page "Fleet Requisition List";
                    Caption = 'Fleet Requisition';
                    Image = Documents;
                }
                action(Action59)
                {
                    RunObject = page "ICT Helpdesk Request List";
                    Caption = 'ICT Help Desk';
                }
                action("p9 Self Services")
                {
                    RunObject = page "p9 Self Services";
                }
            }
            group(Action77)
            {
                Caption = 'Approvals ';
                Image = Purchasing;
                action(Action84)
                {
                    RunObject = page "Approval Entries";
                    Caption = 'Approval Entries';
                    Image = Currency;
                }
                action(Action81)
                {
                    RunObject = page "Approval Request Entries";
                    Caption = 'Approval Request Entries';
                    Image = AccountingPeriods;
                }
            }
            group(Action39)
            {
                Caption = 'Posted Documents & History ';
                Image = FiledPosted;
                action(Action40)
                {
                    RunObject = page "Posted Purchase Receipts";
                    Caption = 'Posted Purchase Receipts';
                }
                action(Action42)
                {
                    RunObject = page "Posted Purchase Invoices";
                    Caption = 'Posted Purchase Invoices';
                }
                action(Action12)
                {
                    RunObject = page "Posted Return Shipments";
                    Caption = 'Posted Return Shipments';
                }
                action(Action15)
                {
                    RunObject = page "Posted Purchase Credit Memos";
                    Caption = 'Posted Purchase Credit Memos';
                }
                action(Action27)
                {
                    RunObject = page "Posted Assembly Orders";
                    Caption = 'Posted Assembly Orders';
                }
                action(Action87)
                {
                    RunObject = page "Purchase Order Archives";
                    Caption = 'Purchase Order Archives';
                }
            }
        }
        area(Creation)
        {
            action(Action18)
            {
                RunObject = page "Purchase Quote";
                Caption = 'Purchase &Quote';
                Promoted = false;
                Image = Quote;
                RunPageMode = Create;
            }
            action(Action16)
            {
                RunObject = page "Purchase Invoice";
                Caption = 'Purchase &Invoice';
                Promoted = false;
                Image = Invoice;
                RunPageMode = Create;
            }
            action(Action4)
            {
                RunObject = page "Purchase Order";
                Caption = 'Purchase &Order';
                Promoted = false;
                Image = Document;
                RunPageMode = Create;
            }
            action(Action2)
            {
                RunObject = page "Purchase Return Order";
                Caption = 'Purchase &Return Order';
                Promoted = false;
                Image = ReturnOrder;
                RunPageMode = Create;
            }
        }
        area(Processing)
        {
            separator(Action24)
            {
                Caption = 'Tasks';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action("[Location List ]")
            {
                RunObject = page "Location List";
                Image = Job;
            }
            action(Action29)
            {
                RunObject = page "Purchase Journal";
                Caption = '&Purchase Journal';
                Image = Journals;
            }
            action(Action30)
            {
                RunObject = page "Item Journal";
                Caption = 'Item &Journal';
                Image = Journals;
            }
            action(Action47)
            {
                RunObject = page "Phys. Inventory Journal";
                Caption = 'Physical Inventory Journal';
                Image = Addresses;
            }
            action(Action11)
            {
                RunObject = page "Order Planning";
                Caption = 'Order Plan&ning';
                Image = Planning;
            }
            separator(Action38)
            {
            }
            action(Action33)
            {
                RunObject = page "Req. Wksh. Names";
                Caption = 'Requisition &Worksheet';
                RunPageView = where("Template Type" = const("Req."), Recurring = const(false));
                Image = Worksheet;
            }
            action(Action34)
            {
                RunObject = page "Purchase Prices";
                Caption = 'Pur&chase Prices';
                Image = Price;
            }
            action(Action41)
            {
                RunObject = page "Purchase Line Discounts";
                Caption = 'Purchase &Line Discounts';
                Image = LineDiscount;
            }
            separator(Action36)
            {
                Caption = 'History';
                // TODO: C/AL property not converted: IsHeader=Yes
            }
            action(Action46)
            {
                RunObject = page Navigate;
                Caption = 'Navi&gate';
                Image = Navigate;
            }
            // BC29: Report 'Missing Report 51511265' is missing
            // action(GRN)
            // {
                // RunObject = report "Missing Report 51511265";
            // }
        }
    }
}
