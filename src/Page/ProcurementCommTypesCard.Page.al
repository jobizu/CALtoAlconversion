page 75233 "Procurement Comm Types Card"
{
    SourceTable = "Procurement Committee Types";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field("Mandate Type"; "Mandate Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Title of Appointing Officer"; "Title of Appointing Officer")
                {
                }
                field("Non-Staff Allowed"; "Non-Staff Allowed")
                {
                }
                field("Min. No. of Members"; "Min. No. of Members")
                {
                }
                field("No. of Appointments Made"; "No. of Appointments Made")
                {
                }
                field(Blocked; Blocked)
                {
                }
            }
            part(Control16; "Procurement Comm Composition")
            {
                SubPageLink = "Committee Type" = field("Committee Type");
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
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action18)
            {
                action("Committee Mandate/Functions")
                {
                    RunObject = page "Procurement Committee Function";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Image = LedgerBook;
                    PromotedCategory = Process;
                }
                action("Committee Appointments")
                {
                    RunObject = page "IFS Tender Committee";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Image = ConfidentialOverview;
                    PromotedCategory = Process;
                }
                action(Members)
                {
                    RunObject = page "IFS Tender Committee Member";
                    RunPageLink = "Committee Type" = field("Committee Type");
                    Promoted = true;
                    Image = Vendor;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
