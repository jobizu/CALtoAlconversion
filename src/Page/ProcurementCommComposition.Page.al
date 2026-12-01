page 75112 "Procurement Comm Composition"
{
    SourceTable = "Procurement Comm Composition";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Committee Type"; "Committee Type")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
                field(Role; Role)
                {
                }
                field(Description; Description)
                {
                }
                field("Minimum No. of Members"; "Minimum No. of Members")
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action9)
            {
                Caption = 'Line';
                action(Action10)
                {
                    RunObject = page "IFS Tender Committee Member";
                    Caption = 'Members';
                    RunPageLink = Role = field(Role), "Committee Type" = field("Committee Type");
                }
            }
        }
    }
}
