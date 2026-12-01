page 75231 "Works Equipment Template Card"
{
    SourceTable = "Works Equipment Template";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Main Works Category"; "Main Works Category")
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field("No. of Purchase Requisitions"; "No. of Purchase Requisitions")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Created Date"; "Created Date")
                {
                }
                field("Created Time"; "Created Time")
                {
                }
            }
            part(Control17; "Works Equipment Template Line")
            {
                SubPageLink = "Equipment Template ID" = field(Code);
                Caption = 'Equipment Types';
            }
        }
        area(FactBoxes)
        {
            systempart(Control13; Outlook)
            {
            }
            systempart(Control14; Notes)
            {
            }
            systempart(Control15; MyNotes)
            {
            }
            systempart(Control16; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action19)
            {
                action("Purchase requisitions")
                {
                    RunObject = page "IFS Purchase Requisitions";
                    RunPageLink = "Document Type" = const("Purchase Requisition"), "Works Equipment Template ID" = field(Code);
                    Promoted = true;
                    Image = ReviewWorksheet;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
