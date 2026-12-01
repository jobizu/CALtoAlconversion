page 65059 "Grant Admin Teams List"
{
    SourceTable = "Grant Admin Team";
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
                field(Name; Name)
                {
                }
                field("Next Task"; "Next Task")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action8)
            {
                Caption = '&Team';
                Image = SalesPurchaseTeam;
                action(Action6)
                {
                    RunObject = page "Admin Team Members";
                    Caption = 'Admin Team Members';
                    ToolTip = 'View a list of admin within the team.';
                    ApplicationArea = Basic, Suite;
                    RunPageLink = "Team Code" = field(Code);
                    Promoted = true;
                    Image = ExportSalesPerson;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
