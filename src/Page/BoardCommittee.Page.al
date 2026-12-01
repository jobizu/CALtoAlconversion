page 55000 "Board Committee"
{
    Caption = 'Board';
    SourceTable = "Board Committees1";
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
                field(Comments; Comments)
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
                field(Mandate; Mandate)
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
