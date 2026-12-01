page 56020 "Copyright Categories"
{
    SourceTable = "Copyright Works Categories";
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
                field("Authentication Devices"; "Authentication Devices")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control6; Outlook)
            {
            }
            systempart(Control7; Notes)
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
                RunObject = page "Copyright Sub-Categories Setup";
                Caption = 'Copyright Right Sub-Categories';
                RunPageLink = "Category Code" = field(Code);
                Promoted = true;
                PromotedIsBig = true;
                Image = Task;
                PromotedCategory = Process;
            }
        }
    }
}
