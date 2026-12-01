page 75287 "Purchase Contract Payment Term"
{
    SourceTable = "Purchase Contract Payment Term";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("No."; "No.")
                {
                }
                field("Instalment Code"; "Instalment Code")
                {
                }
                field("Payment Certificate Type"; "Payment Certificate Type")
                {
                }
                field(Description; Description)
                {
                }
                field("Payment %"; "Payment %")
                {
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Planned Amount"; "Planned Amount")
                {
                }
                field("Planned Amount (LCY)"; "Planned Amount (LCY)")
                {
                }
                field("Paid Amount"; "Paid Amount")
                {
                }
                field("Paid Amount (LCY)"; "Paid Amount (LCY)")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action14)
            {
                Caption = 'Lines';
                action("Purchase Contract Milestone")
                {
                    RunObject = page "Purchase Contract Milestone";
                    RunPageLink = "No." = field("No."), "Payment Instalment Code" = field("Instalment Code");
                    Promoted = true;
                    Image = PlanningWorksheet;
                    PromotedCategory = Category4;
                }
            }
        }
    }
}
