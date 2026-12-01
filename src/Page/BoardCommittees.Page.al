page 55006 "Board Committees"
{
    Caption = 'Categories of Board Committees';
    SourceTable = "Board Committees";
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
                field(Mandate; Mandate)
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action11)
            {
                Caption = 'M&embers';
                Image = Employee;
                action(Action10)
                {
                    RunObject = page "Board Committee Members";
                    Caption = 'Assigned Committee Members';
                    RunPageLink = Committee = field(Code);
                    Promoted = true;
                    Image = Relatives;
                    PromotedCategory = Process;
                }
            }
        }
    }
}
