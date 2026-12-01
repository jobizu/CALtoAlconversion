page 69009 "Brackets Table"
{
    DeleteAllowed = false;
    SourceTable = "Bracket Tablesx";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Bracket Code"; "Bracket Code")
                {
                }
                field("Bracket Description"; "Bracket Description")
                {
                }
                field("Effective Starting Date"; "Effective Starting Date")
                {
                }
                field("Effective End Date"; "Effective End Date")
                {
                }
                field(Gratuity; Gratuity)
                {
                }
                field(Annual; Annual)
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000008; Notes)
            {
            }
            systempart(Control1000000009; MyNotes)
            {
            }
            systempart(Control1000000010; Links)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1000000011)
            {
                RunObject = page "Tax Table";
                Ellipsis = true;
                Caption = '&Brackets Table';
                RunPageLink = "Table Code" = field("Bracket Code");
                Promoted = true;
                Image = Table;
                PromotedCategory = Process;
            }
        }
    }
}
