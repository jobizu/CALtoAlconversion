page 70009 "Vendor Target Groups"
{
    SourceTable = "Vendor Target Groups";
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
            action(Action7)
            {
                RunObject = page "Vendor List";
                Caption = 'Supplier List';
                RunPageLink = "Supplier Type 1" = field(Code);
                Promoted = true;
                PromotedIsBig = true;
                Image = Vendor;
                PromotedOnly = true;
            }
            action("Target Groups Subcategories")
            {
                RunObject = page "Target Groups Subcategories";
                RunPageLink = "Target group code" = field(Code);
                Promoted = true;
                Image = Documents;
                PromotedCategory = Process;
            }
        }
    }
}
