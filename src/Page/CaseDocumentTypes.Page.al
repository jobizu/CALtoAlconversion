page 56033 "Case Document Types"
{
    SourceTable = "Case Document Types";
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
                field("Require Court Date?"; "Require Court Date?")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control6; Notes)
            {
            }
            systempart(Control7; Outlook)
            {
            }
            systempart(Control8; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Action10)
            {
                RunObject = page "Case Document Sub Types";
                Caption = 'Case Document Sub Types';
                RunPageLink = "Case Document Type" = field(Code);
                Promoted = true;
                PromotedIsBig = true;
                Image = process;
            }
        }
    }
}
