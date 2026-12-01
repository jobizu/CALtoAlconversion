page 75104 "Project Key Staff Temp Card"
{
    SourceTable = "Project Key Staff Template";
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
                field("Works Category"; "Works Category")
                {
                }
                field("Effective Date"; "Effective Date")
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
            part(Control17; "Project Staff Template Line")
            {
                SubPageLink = "Key Staff Template ID" = field(Code);
                Caption = 'Staffing Requirements';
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
                    RunPageLink = "Document Type" = const("Purchase Requisition"), "Project Staffing Template ID" = field(Code);
                    Promoted = true;
                    Image = ReviewWorksheet;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
