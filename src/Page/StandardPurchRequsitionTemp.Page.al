page 75234 "Standard Purch Requsition Temp"
{
    SourceTable = "Purchase Requisition Template";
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
                field("Procurement Type"; "Procurement Type")
                {
                }
                field("Template Type"; "Template Type")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Effective Date"; "Effective Date")
                {
                }
                field("Currency Code"; "Currency Code")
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
            part(Control22; "BoQ Template Line1")
            {
                SubPageLink = "BoQ Template ID" = field(Code);
                Caption = 'Requisition Lines';
            }
        }
        area(FactBoxes)
        {
            systempart(Control17; Outlook)
            {
            }
            systempart(Control18; Notes)
            {
            }
            systempart(Control19; MyNotes)
            {
            }
            systempart(Control20; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action10)
            {
                action("Purchase requisitions")
                {
                    RunObject = page "Open Purchase Requisitions";
                    RunPageLink = "Document Type" = const("Purchase Requisition"), "Requisition Template ID" = field(Code);
                    Promoted = true;
                    Image = ReviewWorksheet;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
